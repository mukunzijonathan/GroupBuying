import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../app/l10n.dart';
import '../app/providers.dart';
import '../app/theme.dart';
import '../data/models.dart';

final _rwf = NumberFormat.decimalPattern();

String rwf(int n) => 'RWF ${_rwf.format(n)}';

class ForestButton extends StatelessWidget {
  const ForestButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.loading = false,
    this.color,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool loading;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 44,
      child: FilledButton(
        onPressed: loading ? null : onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: color ?? GuhuzaColors.forest,
          foregroundColor: GuhuzaColors.cream100,
        ),
        child: loading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
              )
            : Text(label),
      ),
    );
  }
}

class GhostButton extends StatelessWidget {
  const GhostButton({super.key, required this.label, required this.onPressed});
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 44,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: Theme.of(context).colorScheme.onSurface,
          side: BorderSide(color: Theme.of(context).dividerColor),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Text(label, style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700)),
      ),
    );
  }
}

class TopTools extends ConsumerWidget {
  const TopTools({super.key, this.showSettings = true});
  final bool showSettings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final theme = ref.watch(themeModeProvider);
    final isRw = locale.languageCode == 'rw';
    final isDark = theme == ThemeMode.dark;
    final pill = Theme.of(context).brightness == Brightness.dark
        ? GuhuzaColors.darkCard
        : Colors.white;

    Widget chip({
      required bool selected,
      required Widget child,
      required VoidCallback onTap,
    }) {
      return GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: selected ? GuhuzaColors.forest : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: DefaultTextStyle(
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: selected ? GuhuzaColors.cream100 : GuhuzaColors.muted,
            ),
            child: IconTheme(
              data: IconThemeData(
                size: 16,
                color: selected ? GuhuzaColors.cream100 : GuhuzaColors.muted,
              ),
              child: child,
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(color: pill, borderRadius: BorderRadius.circular(22)),
          child: Row(
            children: [
              chip(
                selected: !isRw,
                onTap: () => ref.read(localeProvider.notifier).setCode('en'),
                child: const Text('EN'),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Text('|', style: TextStyle(color: GuhuzaColors.muted.withValues(alpha: 0.7))),
              ),
              chip(
                selected: isRw,
                onTap: () => ref.read(localeProvider.notifier).setCode('rw'),
                child: const Text('RWA'),
              ),
            ],
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(color: pill, borderRadius: BorderRadius.circular(22)),
          child: Row(
            children: [
              chip(
                selected: !isDark,
                onTap: () => ref.read(themeModeProvider.notifier).setMode(ThemeMode.light),
                child: const Icon(Icons.wb_sunny_outlined),
              ),
              chip(
                selected: isDark,
                onTap: () => ref.read(themeModeProvider.notifier).setMode(ThemeMode.dark),
                child: const Icon(Icons.dark_mode_outlined),
              ),
            ],
          ),
        ),
        if (showSettings) ...[
          const SizedBox(width: 8),
          Material(
            color: GuhuzaColors.forest,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => context.push('/settings'),
              child: const SizedBox(
                width: 36,
                height: 36,
                child: Icon(Icons.settings, size: 18, color: GuhuzaColors.cream100),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.headlineMedium),
                    if (subtitle case final sub?)
                      Text(
                        sub,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: GuhuzaColors.muted,
                            ),
                      ),
                  ],
                ),
              ),
              ?trailing,
            ],
          ),
          const SizedBox(height: 10),
          const TopTools(),
        ],
      ),
    );
  }
}

class DealPhoto extends StatelessWidget {
  const DealPhoto({super.key, required this.url, this.height = 160, this.radius = 20});
  final String url;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.network(
        url,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Container(
          height: height,
          color: GuhuzaColors.forest,
          alignment: Alignment.center,
          child: const Icon(Icons.shopping_bag_outlined, color: GuhuzaColors.cream100, size: 40),
        ),
      ),
    );
  }
}

class DealCard extends StatelessWidget {
  const DealCard({super.key, required this.deal, required this.onTap});
  final Deal deal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hours = deal.deadline.difference(DateTime.now()).inHours;
    final savePct = deal.retailPrice == 0
        ? 0
        : ((deal.saveAmount / deal.retailPrice) * 100).round();
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFF2C4A3C)
                : const Color(0xFFE8E0D2),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 22,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                DealPhoto(url: deal.imageUrl, height: 148, radius: 0),
                if (savePct > 0)
                  Positioned(
                    left: 12,
                    top: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: GuhuzaColors.gold,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '−$savePct%',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: GuhuzaColors.forest,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(deal.product, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        rwf(deal.wholesalePrice),
                        style: GoogleFonts.plusJakartaSans(
                          fontWeight: FontWeight.w700,
                          color: GuhuzaColors.forest,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        rwf(deal.retailPrice),
                        style: GoogleFonts.plusJakartaSans(
                          color: GuhuzaColors.muted,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: deal.progress,
                      minHeight: 8,
                      color: GuhuzaColors.forest,
                      backgroundColor: GuhuzaColors.cream,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.groups_outlined, size: 16, color: GuhuzaColors.muted),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${deal.currentQty} of ${deal.minQty} ${deal.unit} · ${deal.commitments.length} in',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: GuhuzaColors.muted,
                              ),
                        ),
                      ),
                      Text(
                        deal.status == DealStatus.cancelled
                            ? 'cancelled'
                            : hours < 0
                                ? 'closed'
                                : '${hours}h left',
                        style: GoogleFonts.plusJakartaSans(
                          color: GuhuzaColors.clay,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AsyncBody<T> extends StatelessWidget {
  const AsyncBody({
    super.key,
    required this.async,
    required this.builder,
    required this.empty,
    required this.s,
  });

  final AsyncValue<T> async;
  final Widget Function(T data) builder;
  final bool Function(T data) empty;
  final S s;

  @override
  Widget build(BuildContext context) {
    return async.when(
      loading: () => Center(child: Text(s.loading)),
      error: (e, _) => _StateMessage(
        title: e.toString(),
        action: s.retry,
      ),
      data: (data) {
        if (empty(data)) {
          return _StateMessage(title: s.emptyDeals);
        }
        return builder(data);
      },
    );
  }
}

class _StateMessage extends StatelessWidget {
  const _StateMessage({required this.title, this.action});
  final String title;
  final String? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: GuhuzaColors.forest.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(Icons.shopping_bag_outlined, size: 32, color: GuhuzaColors.forest),
            ),
            const SizedBox(height: 16),
            Text(title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
            if (action != null) ...[
              const SizedBox(height: 8),
              Text(action!, textAlign: TextAlign.center, style: const TextStyle(color: GuhuzaColors.muted)),
            ],
          ],
        ),
      ),
    );
  }
}

class DiluTabBar extends StatelessWidget {
  const DiluTabBar({
    super.key,
    required this.index,
    required this.s,
    required this.onSelect,
  });

  final int index;
  final S s;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final bg = Theme.of(context).brightness == Brightness.dark
        ? GuhuzaColors.darkCard
        : Colors.white;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
        child: SizedBox(
          height: 78,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                height: 64,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    _tab(Icons.home_rounded, s.home, 0),
                    _tab(Icons.grid_view_rounded, s.dilus, 1),
                    const SizedBox(width: 58),
                    _tab(Icons.receipt_long_rounded, s.mine, 3),
                    _tab(Icons.person_outline_rounded, s.you, 4),
                  ],
                ),
              ),
              Positioned(
                top: 0,
                child: GestureDetector(
                  onTap: () => onSelect(2),
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: GuhuzaColors.clay,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: GuhuzaColors.clay.withValues(alpha: 0.4),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 28),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tab(IconData icon, String label, int i) {
    final selected = index == i;
    return Expanded(
      child: InkWell(
        onTap: () => onSelect(i),
        borderRadius: BorderRadius.circular(18),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          decoration: BoxDecoration(
            color: selected ? GuhuzaColors.cream100 : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 20, color: selected ? GuhuzaColors.forest : GuhuzaColors.muted),
              const SizedBox(height: 2),
              Text(
                label,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: selected ? GuhuzaColors.forest : GuhuzaColors.muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String timeLeft(Deal deal) {
  final d = deal.deadline.difference(DateTime.now());
  if (d.isNegative) return '0h';
  if (d.inHours >= 1) return '${d.inHours}h ${d.inMinutes.remainder(60)}m';
  return '${d.inMinutes}m';
}
