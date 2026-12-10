// Walks the app through the eight store-listing screens (2.5). At each one it
// prints `STORE_SHOT <name>` and holds the screen, so a host script can take
// a device screenshot (status bar included) with `xcrun simctl io` or
// `adb exec-out screencap`. Run with:
//   SUHBA_INTEGRATION_TEST=true flutter drive --driver=test_driver/v2_driver.dart \
//     --target=integration_test/store_screenshots_test.dart -d <device>
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/foundation.dart';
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
import 'package:suhba/core/design_system/widgets/citation_marker.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/biography/presentation/section_reader_page.dart';
import 'package:suhba/features/films/presentation/film_view.dart';
import 'package:suhba/features/narration/presentation/narration_controller.dart';
import 'package:suhba/features/ramadan/presentation/ramadan_card.dart';
import 'package:suhba/features/seerah/presentation/seerah_chapter_page.dart';
import 'package:suhba/features/welcome/presentation/welcome_controller.dart';

import '../test/helpers/fake_narration_player.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  /// How long each screen is held for the host to capture it.
  const hold = Duration(seconds: 5);

  late AppDatabase db;
  final settings = MemorySettingsStore();

  Future<ProviderContainer> launch(
    WidgetTester tester,
    String route, {
    DateTime? now,
  }) async {
    final container = ProviderContainer(
      retry: noAutomaticRetry,
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        settingsStoreProvider.overrideWithValue(settings),
        // Films play without a sound.
        narrationPlayerProvider.overrideWithValue(FakeNarrationPlayer()),
        if (now != null) clockProvider.overrideWithValue(() => now),
        appRouterProvider.overrideWithValue(
          buildAppRouter(initialLocation: route),
        ),
      ],
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const SuhbaApp()),
    );
    await tester.pumpAndSettle();
    return container;
  }

  Future<void> close(WidgetTester tester, ProviderContainer container) async {
    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
    await tester.pumpAndSettle();
  }

  Future<void> shot(WidgetTester tester, String name) async {
    await tester.pumpAndSettle();
    debugPrintSynchronously('STORE_SHOT $name');
    await Future<void>.delayed(hold);
    await tester.pumpAndSettle();
  }

  /// The film on the page at [route], playing at its line [line].
  Future<void> film(
    WidgetTester tester,
    String name,
    String route,
    int line,
  ) async {
    final app = await launch(tester, route);
    Future<void> run(Duration time) async {
      final end = DateTime.now().add(time);
      while (DateTime.now().isBefore(end)) {
        await tester.pump(const Duration(milliseconds: 50));
      }
    }

    Future<void> toFilm() async {
      await Scrollable.ensureVisible(
        tester.element(find.byType(WatchOrListen).first),
        alignment: 0.03,
      );
    }

    await toFilm();
    await tester.pumpAndSettle();
    await tester.tap(
      find
          .descendant(
            of: find.byType(WatchOrListen).first,
            matching: find.byIcon(Icons.play_arrow_rounded),
          )
          .first,
    );
    await run(const Duration(seconds: 1));
    final part = app.read(narrationProvider)!.track.parts[line];
    app
        .read(narrationProvider.notifier)
        .seek(part.start + const Duration(seconds: 1));
    await run(const Duration(seconds: 5)); // until the controls hide
    await toFilm();
    await run(const Duration(seconds: 1));
    debugPrintSynchronously('STORE_SHOT $name');
    await run(hold);
    app.read(narrationProvider.notifier).close();
    await tester.pumpAndSettle();
    await close(tester, app);
  }

  testWidgets('store screenshots', (tester) async {
    db = AppDatabase(driftDatabase(name: 'suhba_store_screenshots'));
    await db.delete(db.bookmarks).go();
    await db.delete(db.readingProgressEntries).go();
    await settings.setString(SettingsKeys.themeMode, 'light');
    await settings.setString(SettingsKeys.digitStyle, 'arabicIndic');
    await settings.setString(SettingsKeys.welcomeSeen, WelcomeController.seen);

    // Before a chapter has a reading position to open at.
    await film(tester, '02-prophet', AppRoutes.prophet('ibrahim'), 2);
    await film(
      tester,
      '03-film',
      AppRoutes.seerahChapter('hijrah-to-madinah'),
      4,
    );
    await film(
      tester,
      '04-family',
      AppRoutes.chapter('little-bird', 'little-bird.1'),
      1,
    );

    // A section's source sheet, then half of it read so that Home offers to
    // continue.
    var app = await launch(
      tester,
      AppRoutes.section('aisha', 'aisha.early-life'),
    );
    await tester.tap(
      find
          .descendant(
            of: find.byType(SectionReaderPage),
            matching: find.byType(CitationMarker),
          )
          .first,
    );
    await shot(tester, '05-sources');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    final reader = find.byType(SingleChildScrollView);
    final position = tester
        .state<ScrollableState>(
          find.descendant(of: reader, matching: find.byType(Scrollable)),
        )
        .position;
    await tester.drag(reader, Offset(0, -position.maxScrollExtent / 2));
    await tester.pumpAndSettle();
    await Future<void>.delayed(const Duration(seconds: 2)); // batched progress
    await tester.pumpAndSettle();
    await close(tester, app);

    // A Seerah chapter half read as well: on a tablet the section above fits
    // on one screen, so it has no reading position to continue from.
    app = await launch(tester, AppRoutes.seerahChapter('hijrah-to-madinah'));
    final chapter = find
        .descendant(
          of: find.byType(SeerahChapterPage),
          matching: find.byWidgetPredicate(
            (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
          ),
        )
        .first;
    await tester.drag(
      chapter,
      Offset(
        0,
        -tester.state<ScrollableState>(chapter).position.maxScrollExtent / 2,
      ),
    );
    await tester.pumpAndSettle();
    await Future<void>.delayed(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await close(tester, app);

    for (final (name, route) in [
      ('01-home', AppRoutes.home),
      ('06-seerah', AppRoutes.seerah),
      ('07-profile', AppRoutes.companion('khadijah')),
    ]) {
      app = await launch(tester, route);
      await shot(tester, name);
      await close(tester, app);
    }

    // Home in the middle of Ramadan 1448, at its card.
    app = await launch(tester, AppRoutes.home, now: DateTime(2027, 2, 20, 9));
    await Scrollable.ensureVisible(
      tester.element(find.byType(RamadanCard)),
      alignment: 0.02,
    );
    await shot(tester, '08-ramadan');
    await close(tester, app);
  });
}
