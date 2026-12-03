import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/activity.dart';
import '../features/auth.dart';
import '../features/deals.dart';
import '../features/home.dart';
import '../features/onboarding.dart';
import '../features/profile.dart';
import '../features/settings.dart';
import '../features/shell.dart';
import '../features/splash.dart';
import 'providers.dart';

final _rootKey = GlobalKey<NavigatorState>();
final _shellKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authStateProvider);
  final seen = ref.watch(onboardingProvider);

  return GoRouter(
    navigatorKey: _rootKey,
    initialLocation: '/',
    redirect: (context, state) {
      final loc = state.uri.path;
      final user = auth.value;
      final loggingIn = loc == '/login' || loc == '/signup' || loc == '/onboarding' || loc == '/';
      if (auth.isLoading && loc == '/') return null;
      if (user == null && !loggingIn) return seen ? '/login' : '/onboarding';
      if (user != null && (loc == '/login' || loc == '/signup' || loc == '/onboarding')) {
        return '/home';
      }
      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/onboarding', builder: (_, _) => const OnboardingScreen()),
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      GoRoute(path: '/signup', builder: (_, _) => const SignupScreen()),
      GoRoute(
        path: '/deal/:id',
        parentNavigatorKey: _rootKey,
        builder: (_, state) => DealDetailScreen(id: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/pickup/:id',
        parentNavigatorKey: _rootKey,
        builder: (_, state) => PickupScreen(id: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/create',
        parentNavigatorKey: _rootKey,
        builder: (_, _) => const CreateDealScreen(),
      ),
      GoRoute(
        path: '/settings',
        parentNavigatorKey: _rootKey,
        builder: (_, _) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/password',
        parentNavigatorKey: _rootKey,
        builder: (_, _) => const PasswordScreen(),
      ),
      GoRoute(
        path: '/logout',
        parentNavigatorKey: _rootKey,
        builder: (_, _) => const LogoutScreen(),
      ),
      GoRoute(
        path: '/notifications',
        parentNavigatorKey: _rootKey,
        builder: (_, _) => const NotificationsScreen(),
      ),
      ShellRoute(
        navigatorKey: _shellKey,
        builder: (_, _, child) => AppShell(child: child),
        routes: [
          GoRoute(path: '/home', builder: (_, _) => const HomeScreen()),
          GoRoute(path: '/dilus', builder: (_, _) => const SeeAllScreen()),
          GoRoute(path: '/activity', builder: (_, _) => const ActivityScreen()),
          GoRoute(path: '/profile', builder: (_, _) => const ProfileScreen()),
        ],
      ),
    ],
  );
});
