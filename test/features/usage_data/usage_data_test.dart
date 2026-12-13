import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/analytics/analytics_service.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/quiz/presentation/quiz_providers.dart';
import 'package:suhba/features/quiz/presentation/quiz_widgets.dart';
import 'package:suhba/features/usage_data/presentation/usage_data_page.dart';
import 'package:suhba/features/usage_data/presentation/usage_data_tile.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/pump_app.dart';
import '../../helpers/recording_usage.dart';

void main() {
  setUpAll(loadAppFonts);

  late RecordingUsage sent;
  late MemorySettingsStore settings;
  setUp(() {
    sent = RecordingUsage();
    settings = MemorySettingsStore();
  });

  AppUnderTest appWith({String location = AppRoutes.home, bool on = false}) {
    final analytics = AnalyticsService(sent);
    if (on) analytics.enable();
    return AppUnderTest(
      location: location,
      settings: settings,
      overrides: [analyticsProvider.overrideWithValue(analytics)],
    );
  }

  Future<void> agree(WidgetTester tester, String birthYear) async {
    await tester.tap(find.text('أوافق'));
    await tester.pumpAndSettle();
    expect(sent.log.where((l) => l != 'stop'), isEmpty);
    await tester.enterText(find.byType(TextField), birthYear);
    await tester.pumpAndSettle();
    await tester.tap(find.text('متابعة'));
    await tester.pumpAndSettle();
  }

  // The harness's day is in 2026.
  for (final year in ['2010', '٢٠١٥']) {
    testApp('a reader born in $year sends nothing, for good', (tester) async {
      await appWith().pump(tester);
      await agree(tester, year);
      expect(find.byType(UsageDataPage), findsNothing);
      expect(settings.getString(SettingsKeys.usageData), 'young');
      expect(sent.log.where((l) => l != 'stop'), isEmpty);

      // Not asked again, and no switch to try another year with.
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(600, 3600);
      addTearDown(tester.view.reset);
      await appWith(location: AppRoutes.settings).pump(tester);
      expect(find.byType(UsageDataPage), findsNothing);
      expect(find.byType(UsageDataTile), findsOneWidget);
      expect(find.text('بيانات الاستخدام وتقارير الأعطال'), findsNothing);
    });
  }

  testApp('an impossible year cannot be submitted', (tester) async {
    await appWith().pump(tester);
    for (final year in ['', '12', '1440', '2027']) {
      await tester.pumpAndSettle();
      if (find.byType(TextField).evaluate().isEmpty) {
        await tester.tap(find.text('أوافق'));
        await tester.pumpAndSettle();
      }
      await tester.enterText(find.byType(TextField), year);
      await tester.pumpAndSettle();
      await tester.tap(find.text('متابعة'), warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(find.byType(UsageDataPage), findsOneWidget, reason: year);
    }
    expect(sent.log, isEmpty);
  });

  testApp('refusing sends nothing and is not asked again', (tester) async {
    await appWith().pump(tester);
    expect(find.byType(UsageDataPage), findsOneWidget);
    expect(sent.log, isEmpty);
    await tester.tap(find.text('لا أوافق'));
    await tester.pumpAndSettle();
    expect(find.byType(UsageDataPage), findsNothing);
    expect(settings.getString(SettingsKeys.usageData), 'off');
    expect(sent.log.where((l) => l != 'stop'), isEmpty);

    await appWith().pump(tester);
    expect(find.byType(UsageDataPage), findsNothing);
  });

  testApp('agreeing starts it, with the screen in front', (tester) async {
    final app = appWith();
    await app.pump(tester);
    await agree(tester, '٢٠٠٩');
    expect(settings.getString(SettingsKeys.usageData), 'on');
    expect(sent.log, ['start', 'screen home']);

    // Tabs, pages, pages above the tabs, and back.
    sent.log.clear();
    app.router.go(AppRoutes.companions);
    await tester.pumpAndSettle();
    app.router.go(AppRoutes.companion('abu-bakr'));
    await tester.pumpAndSettle();
    unawaited(app.router.push<void>(AppRoutes.search));
    await tester.pumpAndSettle();
    app.router.pop();
    await tester.pumpAndSettle();
    expect(sent.log, [
      'screen companions',
      'screen companion_profile',
      'screen search',
      'screen companion_profile',
    ]);
  });

  testApp('the question fits a small phone at a large text size', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await appWith().pump(tester);
    expect(tester.takeException(), isNull);
    expect(find.text('أوافق').hitTestable(), findsOneWidget);
    expect(find.text('لا أوافق').hitTestable(), findsOneWidget);
    await tester.tap(find.text('أوافق'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('متابعة').hitTestable(), findsOneWidget);
  });

  testApp('Settings changes the answer', (tester) async {
    await settings.setString(SettingsKeys.usageData, 'on');
    await appWith(location: AppRoutes.settings, on: true).pump(tester);
    final tile = find.text('بيانات الاستخدام وتقارير الأعطال');
    await tester.scrollUntilVisible(tile, 300);
    await tester.ensureVisible(tile);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(settings.getString(SettingsKeys.usageData), 'off');
    expect(sent.log.last, 'stop');

    // Turning it on again asks the whole question again.
    sent.log.clear();
    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(settings.getString(SettingsKeys.usageData), 'off');
    await agree(tester, '1990');
    expect(find.byType(UsageDataPage), findsNothing);
    expect(settings.getString(SettingsKeys.usageData), 'on');
    expect(sent.log.first, 'start');
  });

  void tall(WidgetTester tester) {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(600, 3600);
    addTearDown(tester.view.reset);
  }

  Iterable<String> events() => sent.log.where((l) => l.startsWith('event'));

  testApp('finishing a text counts once', (tester) async {
    tall(tester);
    await settings.setString(SettingsKeys.usageData, 'on');
    await appWith(
      location: AppRoutes.section('abu-bakr', 'abu-bakr.lessons'),
      on: true,
    ).pump(tester);
    expect(events(), isEmpty);
    await tester.tap(find.text('أنهيتُ القراءة'));
    await tester.pumpAndSettle();
    const finished =
        'event reading_completed '
        '{content_type: section, content_id: abu-bakr.lessons}';
    expect(events(), [finished]);
    // Already finished: leaving it says nothing more.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    expect(events(), [finished]);
  });

  testApp('a quiz round counts when it starts and when it ends', (
    tester,
  ) async {
    tall(tester);
    await settings.setString(SettingsKeys.usageData, 'on');
    final app = appWith(location: AppRoutes.quizPlay('seerah'), on: true);
    await app.container.read(quizContentProvider.future);
    await app.pump(tester);
    expect(events(), ['event quiz_started {mode: seerah}']);
    while (find.byType(QuizChoiceTile).evaluate().isNotEmpty) {
      await tester.tap(find.byType(QuizChoiceTile).first);
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FilledButton).last);
      await tester.pumpAndSettle();
    }
    expect(
      events().last,
      matches(r'^event quiz_completed \{mode: seerah, score_range: [\d_]+\}$'),
    );
    expect(events(), hasLength(2));
  });

  testApp('a search counts by whether it found anything, not its words', (
    tester,
  ) async {
    await settings.setString(SettingsKeys.usageData, 'on');
    await appWith(location: AppRoutes.search, on: true).pump(tester);
    for (final query in ['خديجة', 'ظظظظظظ']) {
      await tester.enterText(find.byType(TextField), query);
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpAndSettle();
      await tester.pump(const Duration(seconds: 3));
    }
    expect(events(), [
      'event search_performed {has_results: yes}',
      'event search_performed {has_results: no}',
    ]);
  });
}
