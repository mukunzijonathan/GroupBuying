import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/providers.dart';
import '../widgets/ui.dart';

class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.child});
  final Widget child;

  int _index(BuildContext context) {
    final loc = GoRouterState.of(context).uri.path;
    if (loc.startsWith('/dilus')) return 1;
    if (loc.startsWith('/create')) return 2;
    if (loc.startsWith('/activity')) return 3;
    if (loc.startsWith('/profile')) return 4;
    return 0;
  }

  void _select(BuildContext context, int i) {
    switch (i) {
      case 0:
        context.go('/home');
      case 1:
        context.go('/dilus');
      case 2:
        context.push('/create');
      case 3:
        context.go('/activity');
      case 4:
        context.go('/profile');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    return Scaffold(
      body: child,
      extendBody: false,
      bottomNavigationBar: DiluTabBar(
        index: _index(context),
        s: s,
        onSelect: (i) => _select(context, i),
      ),
    );
  }
}
