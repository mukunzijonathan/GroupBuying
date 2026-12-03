import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../app/l10n.dart';
import '../app/providers.dart';
import '../app/theme.dart';
import '../data/backend.dart';
import '../data/models.dart';
import '../widgets/ui.dart';

class SeeAllScreen extends ConsumerWidget {
  const SeeAllScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final deals = ref.watch(dealsProvider);
    return SafeArea(
      child: Column(
        children: [
          ScreenHeader(title: s.liveDilus, subtitle: s.tapProduct),
          Expanded(
            child: AsyncBody<List<Deal>>(
              async: deals,
              s: s,
              empty: (d) => d.where((e) => e.status == DealStatus.open).isEmpty,
              builder: (all) {
                final live = all.where((d) => d.status == DealStatus.open).toList();
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  itemCount: live.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 14),
                  itemBuilder: (_, i) => DealCard(
                    deal: live[i],
                    onTap: () => context.push('/deal/${live[i].id}'),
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

class DealDetailScreen extends ConsumerStatefulWidget {
  const DealDetailScreen({super.key, required this.id});
  final String id;

  @override
  ConsumerState<DealDetailScreen> createState() => _DealDetailScreenState();
}

class _DealDetailScreenState extends ConsumerState<DealDetailScreen> {
  int _qty = 2;
  bool _loading = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final async = ref.watch(dealProvider(widget.id));
    final me = ref.watch(authStateProvider).value;

    return Scaffold(
      appBar: AppBar(leading: const BackButton()),
      body: async.when(
        loading: () => Center(child: Text(s.loading)),
        error: (e, _) => Center(child: Text('$e')),
        data: (deal) {
          if (deal == null) return const Center(child: Text('Not found'));
          final mine = me == null ? null : deal.mine(me.id);
          final isOrg = me?.id == deal.organiserId;
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            children: [
              DealPhoto(url: deal.imageUrl, height: 220),
              const SizedBox(height: 16),
              Text(deal.product, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                '${s.organiser} · ${deal.organiserName} · ${deal.pickupPoint}',
                style: TextStyle(color: GuhuzaColors.muted),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _priceChip(s.wholesale, rwf(deal.wholesalePrice), GuhuzaColors.forest),
                  const SizedBox(width: 8),
                  _priceChip(s.retail, rwf(deal.retailPrice), GuhuzaColors.muted),
                  const Spacer(),
                  Text(timeLeft(deal), style: GoogleFonts.plusJakartaSans(color: GuhuzaColors.clay, fontWeight: FontWeight.w800)),
                ],
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: deal.progress,
                  minHeight: 10,
                  color: GuhuzaColors.forest,
                  backgroundColor: GuhuzaColors.cream,
                ),
              ),
              const SizedBox(height: 8),
              Text('${deal.remaining} ${deal.unit} ${s.bagsLeft}'),
              const SizedBox(height: 20),
              if (isOrg) ...[
                ForestButton(
                  label: s.openPickup,
                  onPressed: () => context.push('/pickup/${deal.id}'),
                ),
                const SizedBox(height: 10),
                GhostButton(
                  label: s.notifyAll,
                  onPressed: () => ref.read(backendProvider).notifyJoiners(
                        deal.id,
                        'Pickup reminder for ${deal.product}',
                      ),
                ),
                const SizedBox(height: 18),
                ...deal.commitments.map(
                  (c) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(c.userName),
                    subtitle: Text('${c.quantity} ${deal.unit} · ${rwf(deal.payFor(c.quantity))}'),
                    trailing: Text(c.paid ? s.paid : s.waiting),
                  ),
                ),
              ] else if (mine != null) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${s.youPay} ${rwf(deal.payFor(mine.quantity))} · ${mine.quantity} ${deal.unit}',
                    style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700),
                  ),
                ),
              ] else ...[
                Row(
                  children: [
                    IconButton.filledTonal(
                      onPressed: () => setState(() => _qty = (_qty - 1).clamp(1, 20)),
                      icon: const Icon(Icons.remove),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text('$_qty', style: Theme.of(context).textTheme.headlineMedium),
                    ),
                    IconButton.filledTonal(
                      onPressed: () => setState(() => _qty = (_qty + 1).clamp(1, 20)),
                      icon: const Icon(Icons.add),
                    ),
                    const Spacer(),
                    Text('${s.ifYouTake} $_qty, ${s.youPay} ${rwf(deal.payFor(_qty))}'),
                  ],
                ),
                const SizedBox(height: 8),
                if (_error != null)
                  Text(_error!, style: const TextStyle(color: GuhuzaColors.danger)),
                const SizedBox(height: 8),
                ForestButton(
                  label: '${s.commit} $_qty ${deal.unit}',
                  loading: _loading,
                  onPressed: deal.isOpen && me != null
                      ? () async {
                          setState(() {
                            _loading = true;
                            _error = null;
                          });
                          try {
                            await ref.read(backendProvider).joinDeal(
                                  dealId: deal.id,
                                  user: me,
                                  quantity: _qty,
                                );
                          } catch (e) {
                            setState(() => _error = e is AppException ? e.message : '$e');
                          } finally {
                            if (mounted) setState(() => _loading = false);
                          }
                        }
                      : null,
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _priceChip(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.plusJakartaSans(fontSize: 10, fontWeight: FontWeight.w800, color: color)),
          Text(value, style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w800, color: color)),
        ],
      ),
    );
  }
}

class CreateDealScreen extends ConsumerStatefulWidget {
  const CreateDealScreen({super.key});
  @override
  ConsumerState<CreateDealScreen> createState() => _CreateDealScreenState();
}

class _CreateDealScreenState extends ConsumerState<CreateDealScreen> {
  final _form = GlobalKey<FormState>();
  final _product = TextEditingController();
  final _wholesale = TextEditingController();
  final _retail = TextEditingController();
  final _min = TextEditingController();
  final _unit = TextEditingController(text: 'bags');
  final _pickup = TextEditingController();
  bool _loading = false;
  String? _error;
  DateTime _deadline = DateTime.now().add(const Duration(hours: 24));

  @override
  void dispose() {
    _product.dispose();
    _wholesale.dispose();
    _retail.dispose();
    _min.dispose();
    _unit.dispose();
    _pickup.dispose();
    super.dispose();
  }

  Future<void> _submit(S s) async {
    if (!(_form.currentState?.validate() ?? false)) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final id = await publishDeal(
        ref,
        product: _product.text.trim(),
        wholesale: int.parse(_wholesale.text),
        retail: int.parse(_retail.text),
        minQty: int.parse(_min.text),
        unit: _unit.text.trim(),
        pickup: _pickup.text.trim(),
        deadline: _deadline,
      );
      if (mounted) context.go('/deal/$id');
    } catch (e) {
      setState(() => _error = e is AppException ? e.message : '$e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(s.startDeal)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(s.startDealBody, style: TextStyle(color: GuhuzaColors.muted, height: 1.4)),
          const SizedBox(height: 20),
          Form(
            key: _form,
            child: Column(
              children: [
                TextFormField(
                  controller: _product,
                  decoration: InputDecoration(labelText: s.product),
                  validator: (v) => (v == null || v.trim().isEmpty) ? s.requiredField : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _wholesale,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: s.wholesalePrice),
                  validator: (v) => int.tryParse(v ?? '') == null ? s.requiredField : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _retail,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: s.retailPrice),
                  validator: (v) => int.tryParse(v ?? '') == null ? s.requiredField : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _min,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: s.minQty),
                  validator: (v) => (int.tryParse(v ?? '') ?? 0) < 1 ? s.requiredField : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _unit,
                  decoration: InputDecoration(labelText: s.unitLabel),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _pickup,
                  decoration: InputDecoration(labelText: s.pickupPoint),
                  validator: (v) => (v == null || v.trim().isEmpty) ? s.requiredField : null,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Deadline'),
            subtitle: Text(_deadline.toLocal().toString().substring(0, 16)),
            trailing: const Icon(Icons.schedule),
            onTap: () async {
              final date = await showDatePicker(
                context: context,
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 30)),
                initialDate: _deadline,
              );
              if (date == null || !context.mounted) return;
              final time = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.fromDateTime(_deadline),
              );
              setState(() {
                _deadline = DateTime(
                  date.year,
                  date.month,
                  date.day,
                  time?.hour ?? 18,
                  time?.minute ?? 0,
                );
              });
            },
          ),
          if (_error != null) Text(_error!, style: const TextStyle(color: GuhuzaColors.danger)),
          const SizedBox(height: 12),
          ForestButton(label: s.publish, onPressed: () => _submit(s), loading: _loading),
        ],
      ),
    );
  }
}
