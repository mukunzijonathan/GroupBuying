import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../app/providers.dart';
import '../app/theme.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 1400), _go);
  }

  void _go() {
    if (!mounted) return;
    final user = ref.read(authStateProvider).value;
    final seen = ref.read(onboardingProvider);
    if (user != null) {
      context.go('/home');
    } else if (seen) {
      context.go('/login');
    } else {
      context.go('/onboarding');
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    return Scaffold(
      backgroundColor: GuhuzaColors.forest,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: GuhuzaColors.cream100.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Icon(Icons.groups_2_rounded, color: GuhuzaColors.cream100, size: 44),
            ),
            const SizedBox(height: 24),
            Text(
              'Guhuza',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 40,
                fontWeight: FontWeight.w800,
                color: GuhuzaColors.cream100,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              s.splashLine,
              style: GoogleFonts.plusJakartaSans(
                color: GuhuzaColors.gold,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _SplashBadge(n: 1, label: s.splashPool, color: GuhuzaColors.forest),
                const SizedBox(width: 8),
                _SplashBadge(n: 2, label: s.splashPay, color: GuhuzaColors.gold),
                const SizedBox(width: 8),
                _SplashBadge(n: 3, label: s.splashPickup, color: GuhuzaColors.clay),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SplashBadge extends StatelessWidget {
  const _SplashBadge({required this.n, required this.label, required this.color});
  final int n;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      decoration: BoxDecoration(
        color: GuhuzaColors.cream100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Container(
            width: 22,
            height: 22,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: Text(
              '$n',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: GuhuzaColors.cream100,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: GuhuzaColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}
