import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../app/providers.dart';
import '../app/theme.dart';
import '../data/models.dart';
import '../widgets/ui.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final user = ref.watch(authStateProvider).value;
    final deals = ref.watch(dealsProvider);
    final organiser = ref.watch(homeModeProvider);

    return SafeArea(
      child: deals.when(
        loading: () => Center(child: Text(s.loading)),
        error: (e, _) => Center(child: Text(e.toString())),
        data: (all) {
          final live = all.where((d) => d.status == DealStatus.open).toList()
            ..sort((a, b) => a.deadline.compareTo(b.deadline));
          final mineOrg = all.where((d) => d.organiserId == user?.id).toList();
          if (organiser) {
            return _OrganiserHome(userName: user?.name ?? '', deals: mineOrg, s: s);
          }
          final hero = live.isEmpty ? null : live.first;
          return ListView(
            padding: const EdgeInsets.only(bottom: 12),
            children: [
              ScreenHeader(
                title: s.hello(user?.name.split(' ').first ?? 'there'),
                subtitle: user?.quartier,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () =>
                        ref.read(homeModeProvider.notifier).setOrganiser(true),
                    child: Text(s.organising),
                  ),
                ),
              ),
              if (hero != null)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GestureDetector(
                    onTap: () => context.push('/deal/${hero.id}'),
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: GuhuzaColors.forest,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.closing,
                            style: GoogleFonts.plusJakartaSans(
                              color: GuhuzaColors.gold,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            hero.product,
                            style: GoogleFonts.plusJakartaSans(
                              color: GuhuzaColors.cream100,
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${hero.currentQty} of ${hero.minQty} ${hero.unit} · Save ${rwf(hero.saveAmount)} vs retail',
                            style: GoogleFonts.plusJakartaSans(
                              color: GuhuzaColors.cream100.withValues(alpha: 0.85),
                            ),
                          ),
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: hero.progress,
                              minHeight: 8,
                              color: GuhuzaColors.gold,
                              backgroundColor: Colors.white24,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 22, 16, 10),
                child: Row(
                  children: [
                    Text(s.nearYou, style: Theme.of(context).textTheme.titleLarge),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => context.go('/dilus'),
                      child: Text(
                        s.seeAll,
                        style: GoogleFonts.plusJakartaSans(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (live.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(s.emptyDeals, textAlign: TextAlign.center),
                )
              else
                ...live.take(4).map(
                      (d) => Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                        child: DealCard(
                          deal: d,
                          onTap: () => context.push('/deal/${d.id}'),
                        ),
                      ),
                    ),
            ],
          );
        },
      ),
    );
  }
}

class _OrganiserHome extends ConsumerWidget {
  const _OrganiserHome({
    required this.userName,
    required this.deals,
    required this.s,
  });
  final String userName;
  final List<Deal> deals;
  final dynamic s;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final live = deals.where((d) => d.status == DealStatus.open || d.status == DealStatus.locked);
    return ListView(
      padding: const EdgeInsets.only(bottom: 12),
      children: [
        ScreenHeader(
          title: s.organising as String,
          subtitle: userName,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () =>
                  ref.read(homeModeProvider.notifier).setOrganiser(false),
              child: Text(s.joining as String),
            ),
          ),
        ),
        if (live.isEmpty)
          Padding(
            padding: const EdgeInsets.all(32),
            child: Text(s.emptyDeals as String, textAlign: TextAlign.center),
          ),
        ...live.map(
          (d) => Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: DealCard(deal: d, onTap: () => context.push('/deal/${d.id}')),
          ),
        ),
      ],
    );
  }
}
