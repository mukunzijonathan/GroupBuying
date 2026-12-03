import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../app/l10n.dart';
import '../app/providers.dart';
import '../app/theme.dart';
import '../widgets/ui.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _page = PageController();
  int _index = 0;

  @override
  void dispose() {
    _page.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final pages = [
      (s.on1Kicker, s.on1Title, s.on1Body),
      (s.on2Kicker, s.on2Title, s.on2Body),
      (s.on3Kicker, s.on3Title, s.on3Body),
    ];
    final last = _index == pages.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            children: [
              const TopTools(showSettings: false),
              Expanded(
                child: PageView.builder(
                  controller: _page,
                  onPageChanged: (i) => setState(() => _index = i),
                  itemCount: pages.length,
                  itemBuilder: (_, i) {
                    final p = pages[i];
                    return SingleChildScrollView(
                      child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        Text(
                          p.$1,
                          style: GoogleFonts.plusJakartaSans(
                            color: GuhuzaColors.gold,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _OnboardingHero(index: i, s: s),
                        const SizedBox(height: 28),
                        Text(p.$2, style: Theme.of(context).textTheme.headlineMedium),
                        const SizedBox(height: 12),
                        Text(
                          p.$3,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: GuhuzaColors.muted,
                                height: 1.45,
                              ),
                        ),
                      ],
                    ),
                    );
                  },
                ),
              ),
              Row(
                children: List.generate(
                  3,
                  (i) => Container(
                    width: i == _index ? 22 : 8,
                    height: 8,
                    margin: const EdgeInsets.only(right: 6),
                    decoration: BoxDecoration(
                      color: i == _index ? GuhuzaColors.forest : GuhuzaColors.muted.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              if (!last)
                ForestButton(
                  label: s.next,
                  onPressed: () => _page.nextPage(
                    duration: const Duration(milliseconds: 280),
                    curve: Curves.easeOut,
                  ),
                )
              else ...[
                ForestButton(
                  label: s.getStarted,
                  onPressed: () async {
                    await ref.read(onboardingProvider.notifier).complete();
                    if (context.mounted) context.go('/signup');
                  },
                ),
                const SizedBox(height: 10),
                GhostButton(
                  label: s.haveAccount,
                  onPressed: () async {
                    await ref.read(onboardingProvider.notifier).complete();
                    if (context.mounted) context.go('/login');
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingHero extends StatelessWidget {
  const _OnboardingHero({required this.index, required this.s});
  final int index;
  final S s;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: GuhuzaColors.forest,
        borderRadius: BorderRadius.circular(28),
      ),
      child: switch (index) {
        0 => _HeroPool(s: s),
        1 => _HeroUnlock(s: s),
        _ => _HeroPay(s: s),
      },
    );
  }
}

class _HeroPool extends StatelessWidget {
  const _HeroPool({required this.s});
  final S s;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 44,
          width: 108,
          child: Stack(
            children: [
              for (var i = 0; i < 3; i++)
                Positioned(
                  left: i * 28.0,
                  child: CircleAvatar(
                    radius: 22,
                    backgroundColor: i == 1 ? GuhuzaColors.gold : GuhuzaColors.cream100,
                    child: Text(
                      ['A', 'J', 'D'][i],
                      style: GoogleFonts.plusJakartaSans(
                        fontWeight: FontWeight.w800,
                        color: GuhuzaColors.forest,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          s.onHeroNeighbours,
          style: GoogleFonts.plusJakartaSans(
            color: GuhuzaColors.cream100,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          decoration: BoxDecoration(
            color: GuhuzaColors.cream100,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '25kg Premium Rice',
                style: GoogleFonts.plusJakartaSans(
                  fontWeight: FontWeight.w800,
                  color: GuhuzaColors.ink,
                ),
              ),
              Text(
                '18 of 25 bags  ·  RWF 18,500',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  color: GuhuzaColors.muted,
                ),
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: const LinearProgressIndicator(
                  value: 0.72,
                  minHeight: 8,
                  color: GuhuzaColors.forest,
                  backgroundColor: GuhuzaColors.cream,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HeroUnlock extends StatelessWidget {
  const _HeroUnlock({required this.s});
  final S s;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: GuhuzaColors.cream100,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Text(
                'IKIRANGUZO',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: GuhuzaColors.gold,
                  letterSpacing: 1.2,
                ),
              ),
              Text(
                'RWF 18,500',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: GuhuzaColors.ink,
                ),
              ),
              Text(
                s.onHeroRetail,
                style: GoogleFonts.plusJakartaSans(
                  color: GuhuzaColors.muted,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          s.onHeroUnlockLine,
          textAlign: TextAlign.center,
          style: GoogleFonts.plusJakartaSans(
            color: GuhuzaColors.cream100,
            fontSize: 13,
            height: 1.35,
          ),
        ),
      ],
    );
  }
}

class _HeroPay extends StatelessWidget {
  const _HeroPay({required this.s});
  final S s;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: GuhuzaColors.cream100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            s.onHeroPayExact,
            style: GoogleFonts.plusJakartaSans(color: GuhuzaColors.muted, fontSize: 13),
          ),
          Text(
            'RWF 37,000',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: GuhuzaColors.ink,
            ),
          ),
          Text(
            s.onHeroBags,
            style: GoogleFonts.plusJakartaSans(color: GuhuzaColors.muted, fontSize: 13),
          ),
          const SizedBox(height: 8),
          Text(
            s.onHeroTicked,
            style: GoogleFonts.plusJakartaSans(
              color: GuhuzaColors.forest,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
