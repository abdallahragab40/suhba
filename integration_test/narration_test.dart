// Plays a real recording through the device's own audio. Run with:
//   flutter test integration_test/narration_test.dart -d <device>
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:suhba/app/app.dart';
import 'package:suhba/app/provider_retry.dart';
import 'package:suhba/app/router/app_router.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/database/app_database.dart';
import 'package:suhba/core/database/database_provider.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/films/presentation/film.dart';
import 'package:suhba/features/narration/data/device_narration_player.dart';
import 'package:suhba/features/narration/presentation/narration_controller.dart';
import 'package:suhba/features/welcome/presentation/welcome_controller.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'every kind of recording plays, moves and resumes',
    (tester) async {
      final settings = MemorySettingsStore();
      await settings.setString(
        SettingsKeys.welcomeSeen,
        WelcomeController.seen,
      );
      final db = AppDatabase(driftDatabase(name: 'suhba_e2e'));
      final container = ProviderContainer(
        retry: noAutomaticRetry,
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          settingsStoreProvider.overrideWithValue(settings),
          narrationPlayerProvider.overrideWithValue(DeviceNarrationPlayer()),
        ],
      );
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const SuhbaApp(),
        ),
      );
      await tester.pumpAndSettle();

      Future<void> wait(int seconds) async {
        final end = DateTime.now().add(Duration(seconds: seconds));
        while (DateTime.now().isBefore(end)) {
          await tester.pump(const Duration(milliseconds: 100));
        }
      }

      final tracks = await container.read(narrationIndexProvider.future);
      final kinds = {for (final id in tracks.keys) id.split('/').first: id};
      NarrationState? now() => container.read(narrationProvider);

      for (final MapEntry(key: kind, value: id) in kinds.entries) {
        final name = id.split('/').last;
        container.read(appRouterProvider).go(switch (kind) {
          'seerah' => AppRoutes.seerahChapter(name),
          'stories' => AppRoutes.chapter(name.split('.').first, name),
          _ => AppRoutes.companion(name),
        });
        await tester.pumpAndSettle();
        final listen = films.containsKey(id)
            ? find.byIcon(Icons.play_arrow_rounded).first
            : find.byIcon(Icons.headphones_outlined);
        await tester.ensureVisible(listen);
        await tester.pumpAndSettle();
        await tester.tap(listen);
        await wait(6);
        expect(now()?.playing, isTrue, reason: id);
        expect(now()!.position, greaterThan(const Duration(seconds: 3)));

        // A jump lands on the line.
        final line = now()!.track.parts[3];
        container.read(narrationProvider.notifier).seek(line.start);
        await wait(2);
        expect(now()!.part.unit, line.unit, reason: id);
        expect(now()!.position, greaterThan(line.start));
        // For a screenshot of the marked text.
        debugPrint('LISTENING $id ${line.unit}');
        await wait(8);

        container.read(narrationProvider.notifier).toggle();
        await wait(1);
        expect(now()?.playing, isFalse);
        final left = now()!.position;
        container.read(narrationProvider.notifier).close();
        await wait(1);
        expect(now(), isNull);

        await tester.tap(listen);
        await wait(3);
        expect(
          now()!.position,
          greaterThanOrEqualTo(left - const Duration(seconds: 1)),
        );
        container.read(narrationProvider.notifier).close();
        await wait(1);
      }

      // A name is said to its end.
      final bilal = tracks['companions/bilal']!;
      final said = Stopwatch()..start();
      await container
          .read(narrationPlayerProvider)
          .say(bilal, Duration.zero, bilal.parts[1].start);
      expect(said.elapsed, greaterThan(bilal.parts[1].start * 0.8));
      expect(said.elapsed, lessThan(const Duration(seconds: 8)));
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );
}
