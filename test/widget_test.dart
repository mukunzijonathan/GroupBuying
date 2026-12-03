import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:guhuza/app/app.dart';
import 'package:guhuza/app/providers.dart';
import 'package:guhuza/data/backend.dart';

void main() {
  testWidgets('Splash shows Guhuza', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          prefsProvider.overrideWithValue(prefs),
          backendProvider.overrideWithValue(MemoryBackend()),
        ],
        child: const GuhuzaApp(),
      ),
    );
    expect(find.text('Guhuza'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
  });
}
