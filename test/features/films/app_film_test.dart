import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/narration/domain/narration_player.dart';
import 'package:suhba/features/narration/presentation/narration_controller.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_bundle.dart';
import '../../helpers/fake_narration_player.dart';

void main() {
  final title = find.text('جولة في صُحبة');
  Finder film() => find.bySemanticsLabel('شاهد الفيلم');

  AppUnderTest app(
    SettingsStore settings, {
    FakeNarrationPlayer? player,
    String location = AppRoutes.home,
  }) => AppUnderTest(
    location: location,
    settings: settings,
    bundle: MemoryAssetBundle.builtContent()
      ..files['assets/narration/index.json'] = jsonEncode({
        'app/overview': {
          'file': 'app_overview.m4a',
          'seconds': 30,
          'parts': [
            {'unit': 'line.0', 'start': 0.0},
            {'unit': 'line.5', 'start': 25.0},
          ],
        },
      }),
    overrides: [
      if (player != null) narrationPlayerProvider.overrideWithValue(player),
    ],
  );

  testApp('Home shows the film about the app; hidden, one line brings it '
      'back', (tester) async {
    final settings = MemorySettingsStore();
    await app(settings).pump(tester);
    expect(title, findsOneWidget);
    await tester.tap(find.byTooltip('أخفِ الفيلم'));
    await tester.pumpAndSettle();
    expect(title, findsNothing);

    final player = FakeNarrationPlayer();
    await app(settings, player: player).pump(tester);
    expect(title, findsNothing);
    await tester.tap(find.text('شاهد الفيلم'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byTooltip('أخفِ الفيلم'), findsOneWidget);
    expect(player.calls.last, 'play');
    expect(find.text('شاهد الفيلم'), findsNothing);
    await player.pause();
    await tester.pumpAndSettle();

    // It stays, until it is hidden again.
    await app(settings).pump(tester);
    expect(title, findsOneWidget);
    await tester.tap(find.byTooltip('أخفِ الفيلم'));
    await tester.pumpAndSettle();
    await app(settings, location: AppRoutes.about).pump(tester);
    expect(film(), findsOneWidget);
  });

  testApp('the prophets page shows its own film, and its line once hidden', (
    tester,
  ) async {
    final settings = MemorySettingsStore();
    final bundle = MemoryAssetBundle.builtContent()
      ..files['assets/narration/index.json'] = jsonEncode({
        'app/prophets': {
          'file': 'app_prophets.m4a',
          'seconds': 30,
          'parts': [
            {'unit': 'line.0', 'start': 0.0},
          ],
        },
      });
    final prophets = find.text('جولة مع الأنبياء');
    await AppUnderTest(
      location: AppRoutes.prophets,
      settings: settings,
      bundle: bundle,
    ).pump(tester);
    expect(prophets, findsOneWidget);
    expect(film(), findsOneWidget);
    await tester.tap(find.byTooltip('أخفِ الفيلم'));
    await tester.pumpAndSettle();
    expect(prophets, findsNothing);

    await AppUnderTest(
      location: AppRoutes.prophets,
      settings: settings,
      bundle: bundle,
    ).pump(tester);
    expect(prophets, findsNothing);
    expect(find.text('شاهد الفيلم'), findsOneWidget);
  });

  testApp('it stays after it has been watched', (tester) async {
    final settings = MemorySettingsStore();
    final player = FakeNarrationPlayer();
    await app(settings, player: player).pump(tester);
    await tester.tap(film());
    await tester.pump(const Duration(milliseconds: 100));
    player
      ..tell(PlayerStatus.playing, const Duration(seconds: 29))
      ..tell(PlayerStatus.ended, Duration.zero);
    await tester.pumpAndSettle();
    await app(settings).pump(tester);
    expect(title, findsOneWidget);
  });

  testApp('on its page it shows its captions, which can be turned off', (
    tester,
  ) async {
    // A small phone held upright, with the largest text.
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(360, 740);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final caption = find.text(
      'صُحبة: السيرة النبوية وسِيَر الصحابة في تطبيق واحد',
    );
    final player = FakeNarrationPlayer();
    await app(MemorySettingsStore(), player: player).pump(tester);
    await tester.tap(film());
    await tester.pump(const Duration(milliseconds: 100));
    player.tell(PlayerStatus.paused, const Duration(seconds: 1));
    await tester.pump();
    expect(caption, findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byTooltip('الكلام مكتوبًا على الشاشة'));
    await tester.pump();
    expect(caption, findsNothing);

    // One choice for every film: off on the page is off on the whole screen,
    // where they can be turned on again.
    await tester.tap(find.byTooltip('ملء الشاشة'));
    await tester.pumpAndSettle();
    expect(caption, findsNothing);
    await tester.tap(find.byTooltip('الكلام مكتوبًا على الشاشة').last);
    await tester.pumpAndSettle();
    expect(caption, findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.byTooltip('أغلق ملء الشاشة'));
    await tester.pumpAndSettle();
    await player.stop();
    await tester.pumpAndSettle();
  });

  testApp('a long caption keeps clear of the full screen button', (
    tester,
  ) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(360, 740);
    addTearDown(tester.view.reset);
    final player = FakeNarrationPlayer();
    await app(MemorySettingsStore(), player: player).pump(tester);
    await tester.tap(film());
    await tester.pump(const Duration(milliseconds: 100));
    player.tell(PlayerStatus.playing, const Duration(seconds: 1));
    void clear() {
      final caption = find.ancestor(
        of: find.text('صُحبة: السيرة النبوية وسِيَر الصحابة في تطبيق واحد'),
        matching: find.byType(DecoratedBox),
      );
      expect(
        tester
            .getRect(caption.first)
            .overlaps(tester.getRect(find.byTooltip('ملء الشاشة'))),
        isFalse,
      );
    }

    await tester.pump();
    expect(find.byType(Slider), findsOneWidget);
    clear();
    // The controls leave, and the caption comes down to where they were.
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      player.tell(PlayerStatus.playing, const Duration(seconds: 1));
    }
    expect(find.byType(Slider), findsNothing);
    clear();
    await player.pause();
    await tester.pumpAndSettle();
  });

  testApp('left at its very end, it starts again', (tester) async {
    final player = FakeNarrationPlayer();
    final settings = MemorySettingsStore();
    await settings.setString(
      SettingsKeys.narrationPlaces,
      jsonEncode({'app/overview': 29}),
    );
    await app(settings, player: player).pump(tester);
    await tester.tap(film());
    await tester.pump(const Duration(milliseconds: 100));
    expect(player.calls.first, 'load app/overview at 0');
    await player.pause();
    await tester.pumpAndSettle();
  });
}
