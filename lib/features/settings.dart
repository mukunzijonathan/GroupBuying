import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/providers.dart';
import '../app/theme.dart';
import '../data/backend.dart';
import '../widgets/ui.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(s.settings)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const TopTools(showSettings: false),
          const SizedBox(height: 16),
          ListTile(
            title: Text(s.language),
            trailing: Text(ref.watch(localeProvider).languageCode == 'rw' ? 'RWA' : 'EN'),
          ),
          ListTile(
            title: Text(s.theme),
            trailing: Icon(
              ref.watch(themeModeProvider) == ThemeMode.dark
                  ? Icons.dark_mode
                  : Icons.wb_sunny_outlined,
            ),
          ),
          ListTile(
            title: Text(s.changePassword),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/password'),
          ),
          ListTile(
            title: Text(s.logOut, style: const TextStyle(color: GuhuzaColors.danger)),
            onTap: () => context.push('/logout'),
          ),
        ],
      ),
    );
  }
}

class PasswordScreen extends ConsumerStatefulWidget {
  const PasswordScreen({super.key});
  @override
  ConsumerState<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends ConsumerState<PasswordScreen> {
  final _form = GlobalKey<FormState>();
  final _current = TextEditingController();
  final _next = TextEditingController();
  final _confirm = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _current.dispose();
    _next.dispose();
    _confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(s.changePassword)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Form(
            key: _form,
            child: Column(
              children: [
                TextFormField(
                  controller: _current,
                  obscureText: true,
                  decoration: InputDecoration(labelText: s.currentPassword),
                  validator: (v) => (v == null || v.isEmpty) ? s.requiredField : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _next,
                  obscureText: true,
                  decoration: InputDecoration(labelText: s.newPassword),
                  validator: (v) => (v == null || v.length < 8) ? s.invalidPassword : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _confirm,
                  obscureText: true,
                  decoration: InputDecoration(labelText: s.confirmPassword),
                  validator: (v) => v != _next.text ? s.passwordMismatch : null,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (_error != null) Text(_error!, style: const TextStyle(color: GuhuzaColors.danger)),
          ForestButton(
            label: s.savePassword,
            loading: _loading,
            onPressed: () async {
              if (!(_form.currentState?.validate() ?? false)) return;
              setState(() {
                _loading = true;
                _error = null;
              });
              try {
                await ref.read(backendProvider).changePassword(
                      current: _current.text,
                      next: _next.text,
                    );
                if (context.mounted) context.pop();
              } catch (e) {
                setState(() => _error = e is AppException ? e.message : '$e');
              } finally {
                if (mounted) setState(() => _loading = false);
              }
            },
          ),
        ],
      ),
    );
  }
}

class LogoutScreen extends ConsumerWidget {
  const LogoutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.leaveTitle, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 12),
            Text(s.leaveBody, style: const TextStyle(color: GuhuzaColors.muted, height: 1.4)),
            const Spacer(),
            ForestButton(
              label: s.logOut,
              color: GuhuzaColors.danger,
              onPressed: () async {
                await ref.read(backendProvider).signOut();
                if (context.mounted) context.go('/login');
              },
            ),
            const SizedBox(height: 10),
            GhostButton(label: s.stay, onPressed: () => context.pop()),
          ],
        ),
      ),
    );
  }
}
