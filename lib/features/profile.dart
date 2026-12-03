import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

import '../app/providers.dart';
import '../app/theme.dart';
import '../widgets/ui.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final user = ref.watch(authStateProvider).value;
    final deals = ref.watch(dealsProvider).value ?? const [];
    final organised = deals.where((d) => d.organiserId == user?.id).length;
    final joined = deals.where((d) => user != null && d.mine(user.id) != null).length;
    final saved = deals.fold<int>(0, (sum, d) {
      if (user == null) return sum;
      final mine = d.mine(user.id);
      if (mine == null) return sum;
      return sum + d.saveAmount * mine.quantity;
    });

    return SafeArea(
      child: ListView(
        children: [
          ScreenHeader(
            title: s.you,
            trailing: IconButton(
              onPressed: () => context.push('/notifications'),
              icon: const Icon(Icons.notifications_none_rounded),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () async {
                      if (user == null) return;
                      final file = await ImagePicker().pickImage(source: ImageSource.gallery);
                      if (file == null) return;
                      await ref.read(backendProvider).updateProfile(
                            user.copyWith(photoUrl: file.path),
                          );
                    },
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 36,
                          backgroundColor: GuhuzaColors.forest,
                          child: Text(
                            user?.initials ?? 'G',
                            style: GoogleFonts.plusJakartaSans(
                              color: GuhuzaColors.cream100,
                              fontWeight: FontWeight.w800,
                              fontSize: 22,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: CircleAvatar(
                            radius: 12,
                            backgroundColor: GuhuzaColors.forest,
                            child: const Icon(Icons.photo_camera, size: 12, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user?.name ?? '', style: Theme.of(context).textTheme.titleLarge),
                        Text(
                          '${user?.quartier ?? ''} · ${s.organiser} + ${s.joining}',
                          style: const TextStyle(color: GuhuzaColors.muted),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Row(
              children: [
                _StatChip(label: '$organised', title: s.organiser),
                const SizedBox(width: 10),
                _StatChip(label: '$joined', title: s.joined),
                const SizedBox(width: 10),
                _StatChip(label: rwf(saved), title: s.saved),
              ],
            ),
          ),
          ListTile(
            title: Text(s.organising),
            trailing: Text('$organised ${s.live}'),
            onTap: () => ref.read(homeModeProvider.notifier).setOrganiser(true),
          ),
          ListTile(
            title: Text(s.settings),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/settings'),
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.title});
  final String label;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFF2C4A3C)
                : const Color(0xFFE8E0D2),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 2),
            Text(title, style: const TextStyle(color: GuhuzaColors.muted, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
