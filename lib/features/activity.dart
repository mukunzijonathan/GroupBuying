import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/providers.dart';
import '../app/theme.dart';
import '../widgets/ui.dart';

class ActivityScreen extends ConsumerWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final me = ref.watch(authStateProvider).value;
    final deals = ref.watch(dealsProvider);

    return SafeArea(
      child: Column(
        children: [
          ScreenHeader(title: s.myDilus, subtitle: s.myDilusSub),
          Expanded(
            child: deals.when(
              loading: () => Center(child: Text(s.loading)),
              error: (e, _) => Center(child: Text('$e')),
              data: (all) {
                final mine = all.where((d) {
                  if (me == null) return false;
                  return d.organiserId == me.id || d.mine(me.id) != null;
                }).toList();
                if (mine.isEmpty) {
                  return Center(child: Text(s.emptyActivity));
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  itemCount: mine.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 14),
                  itemBuilder: (_, i) => DealCard(
                    deal: mine[i],
                    onTap: () => context.push('/deal/${mine[i].id}'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class PickupScreen extends ConsumerWidget {
  const PickupScreen({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final async = ref.watch(dealProvider(id));
    return Scaffold(
      appBar: AppBar(title: Text(s.pickup)),
      body: async.when(
        loading: () => Center(child: Text(s.loading)),
        error: (e, _) => Center(child: Text('$e')),
        data: (deal) {
          if (deal == null) return const Center(child: Text('Not found'));
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(deal.product, style: Theme.of(context).textTheme.titleLarge),
              Text(deal.pickupPoint, style: const TextStyle(color: GuhuzaColors.muted)),
              const SizedBox(height: 16),
              ...deal.commitments.map((c) {
                return Card(
                  child: SwitchListTile(
                    title: Text(c.userName),
                    subtitle: Text(
                      '${c.quantity} ${deal.unit} · ${rwf(deal.payFor(c.quantity))} · ${c.paid ? s.paid : s.waiting}',
                    ),
                    value: c.collected,
                    onChanged: (v) {
                      if (v) {
                        ref.read(backendProvider).markCollected(deal.id, c.userId);
                      }
                    },
                  ),
                );
              }),
              const SizedBox(height: 12),
              ForestButton(
                label: s.paid,
                onPressed: () {
                  for (final c in deal.commitments) {
                    ref.read(backendProvider).markPaid(deal.id, c.userId);
                  }
                },
              ),
            ],
          );
        },
      ),
    );
  }
}

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final notices = ref.watch(noticesProvider);
    return Scaffold(
      appBar: AppBar(title: Text(s.notifications)),
      body: notices.when(
        loading: () => Center(child: Text(s.loading)),
        error: (e, _) => Center(child: Text('$e')),
        data: (items) {
          if (items.isEmpty) {
            return const Center(child: Text('—'));
          }
          return ListView.separated(
            itemCount: items.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (_, i) {
              final n = items[i];
              return ListTile(
                title: Text(n.title),
                subtitle: Text(n.body),
                onTap: n.dealId == null ? null : () => context.push('/deal/${n.dealId}'),
              );
            },
          );
        },
      ),
    );
  }
}
