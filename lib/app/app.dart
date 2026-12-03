import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'providers.dart';
import 'router.dart';
import 'theme.dart';

class GuhuzaApp extends ConsumerWidget {
  const GuhuzaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final mode = ref.watch(themeModeProvider);
    return MaterialApp.router(
      title: 'Guhuza',
      debugShowCheckedModeBanner: false,
      theme: GuhuzaTheme.light,
      darkTheme: GuhuzaTheme.dark,
      themeMode: mode,
      routerConfig: router,
    );
  }
}
