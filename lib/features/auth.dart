import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/providers.dart';
import '../app/theme.dart';
import '../data/backend.dart';
import '../widgets/ui.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});
  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await ref.read(backendProvider).signIn(
            email: _email.text,
            password: _password.text,
          );
      if (mounted) context.go('/home');
    } catch (e) {
      setState(() => _error = e is AppException ? e.message : e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            const TopTools(showSettings: false),
            const SizedBox(height: 28),
            Text(s.helloDot, style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            Text(s.loginBody, style: TextStyle(color: GuhuzaColors.muted, height: 1.4)),
            const SizedBox(height: 28),
            Form(
              key: _form,
              child: Column(
                children: [
                  TextFormField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(labelText: s.email),
                    validator: (v) =>
                        (v == null || !v.contains('@')) ? s.invalidEmail : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _password,
                    obscureText: true,
                    decoration: InputDecoration(labelText: s.password),
                    validator: (v) =>
                        (v == null || v.length < 8) ? s.invalidPassword : null,
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(onPressed: () {}, child: Text(s.forgot)),
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(_error!, style: const TextStyle(color: GuhuzaColors.danger)),
              ),
            ForestButton(label: s.logIn, onPressed: _submit, loading: _loading),
            const SizedBox(height: 12),
            GhostButton(label: s.createAccount, onPressed: () => context.go('/signup')),
          ],
        ),
      ),
    );
  }
}

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});
  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _quartier = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _quartier.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await ref.read(backendProvider).signUp(
            name: _name.text,
            email: _email.text,
            password: _password.text,
            quartier: _quartier.text,
          );
      if (mounted) context.go('/home');
    } catch (e) {
      setState(() => _error = e is AppException ? e.message : e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            const TopTools(showSettings: false),
            const SizedBox(height: 24),
            Text(s.signupTitle, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 24),
            Form(
              key: _form,
              child: Column(
                children: [
                  TextFormField(
                    controller: _name,
                    decoration: InputDecoration(labelText: s.fullName),
                    validator: (v) => (v == null || v.trim().isEmpty) ? s.requiredField : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(labelText: s.email),
                    validator: (v) =>
                        (v == null || !v.contains('@')) ? s.invalidEmail : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _password,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: s.password,
                      helperText: s.minChars,
                    ),
                    validator: (v) =>
                        (v == null || v.length < 8) ? s.invalidPassword : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _quartier,
                    decoration: InputDecoration(labelText: s.quartier),
                    validator: (v) => (v == null || v.trim().isEmpty) ? s.requiredField : null,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(_error!, style: const TextStyle(color: GuhuzaColors.danger)),
              ),
            ForestButton(label: s.create, onPressed: _submit, loading: _loading),
            const SizedBox(height: 12),
            GhostButton(label: s.haveAccount, onPressed: () => context.go('/login')),
          ],
        ),
      ),
    );
  }
}
