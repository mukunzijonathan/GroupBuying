import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../data/backend.dart';
import '../data/models.dart';
import 'l10n.dart';

final prefsProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('prefs override missing');
});

final backendProvider = Provider<GuhuzaBackend>((ref) {
  throw UnimplementedError('backend override missing');
});

class LocaleController extends Notifier<Locale> {
  @override
  Locale build() {
    final code = ref.watch(prefsProvider).getString('locale') ?? 'en';
    return Locale(code);
  }

  Future<void> setCode(String code) async {
    state = Locale(code);
    await ref.read(prefsProvider).setString('locale', code);
  }

  void toggle() => setCode(state.languageCode == 'rw' ? 'en' : 'rw');
}

final localeProvider = NotifierProvider<LocaleController, Locale>(
  LocaleController.new,
);

class ThemeController extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    final raw = ref.watch(prefsProvider).getString('theme') ?? 'light';
    return raw == 'dark' ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> setMode(ThemeMode mode) async {
    state = mode;
    await ref.read(prefsProvider).setString(
          'theme',
          mode == ThemeMode.dark ? 'dark' : 'light',
        );
  }

  void toggle() =>
      setMode(state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
}

final themeModeProvider = NotifierProvider<ThemeController, ThemeMode>(
  ThemeController.new,
);

class OnboardingController extends Notifier<bool> {
  @override
  bool build() => ref.watch(prefsProvider).getBool('seenOnboarding') ?? false;

  Future<void> complete() async {
    state = true;
    await ref.read(prefsProvider).setBool('seenOnboarding', true);
  }
}

final onboardingProvider = NotifierProvider<OnboardingController, bool>(
  OnboardingController.new,
);

final stringsProvider = Provider<S>((ref) {
  return ref.watch(localeProvider).languageCode == 'rw' ? S.rwa : S.en;
});

final authStateProvider = StreamProvider<AppUser?>((ref) {
  return ref.watch(backendProvider).authState();
});

final dealsProvider = StreamProvider<List<Deal>>((ref) {
  return ref.watch(backendProvider).watchDeals();
});

final dealProvider = StreamProvider.family<Deal?, String>((ref, id) {
  return ref.watch(backendProvider).watchDeal(id);
});

final noticesProvider = StreamProvider<List<AppNotice>>((ref) {
  final user = ref.watch(authStateProvider).value;
  if (user == null) return Stream.value(const []);
  return ref.watch(backendProvider).watchNotices(user.id);
});

class HomeModeController extends Notifier<bool> {
  @override
  bool build() => false;
  void setOrganiser(bool value) => state = value;
}

final homeModeProvider = NotifierProvider<HomeModeController, bool>(
  HomeModeController.new,
);

Future<String> publishDeal(
  WidgetRef ref, {
  required String product,
  required int wholesale,
  required int retail,
  required int minQty,
  required String unit,
  required String pickup,
  required DateTime deadline,
}) async {
  final user = ref.read(authStateProvider).value;
  if (user == null) throw AppException('Sign in first.');
  final deal = Deal(
    id: const Uuid().v4(),
    product: product,
    imageUrl:
        'https://images.unsplash.com/photo-1542838132-92c53300491e?w=1200',
    wholesalePrice: wholesale,
    retailPrice: retail,
    minQty: minQty,
    currentQty: 0,
    unit: unit,
    organiserId: user.id,
    organiserName: user.name,
    pickupPoint: pickup,
    deadline: deadline,
    status: DealStatus.open,
    commitments: const [],
  );
  return ref.read(backendProvider).createDeal(deal);
}
