import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/domain/umm_al_qura.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/ramadan/domain/ramadan_season.dart';
import 'package:suhba/features/reminders/presentation/reminder_providers.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_reminder_service.dart';

void main() {
  DateTime day(int month, int d) => UmmAlQuraDate(
    1448,
    month,
    d,
  ).toGregorian().add(const Duration(hours: 12));

  void tall(WidgetTester tester) {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(420, 1400);
    addTearDown(tester.view.reset);
  }

  testApp('no card outside the season', (tester) async {
    await AppUnderTest(now: DateTime(2026, 12, 10)).pump(tester);
    expect(find.text('رمضان كريم'), findsNothing);
    expect(find.text('رمضان على الأبواب'), findsNothing);
  });

  testApp('a week before, the days left, and nothing to scroll to', (
    tester,
  ) async {
    tall(tester);
    await AppUnderTest(now: day(8, 24)).pump(tester);
    expect(find.text('رمضان على الأبواب'), findsOneWidget);
    expect(find.textContaining('بتقويم أم القرى'), findsWidgets);
    expect(find.text('قصص هذا الشهر'), findsNothing);
    expect(find.text('اقرأ في السيرة'), findsNothing);
  });

  testApp('in Ramadan: its day, its source, this month, and hiding it', (
    tester,
  ) async {
    tall(tester);
    final settings = MemorySettingsStore();
    final app = AppUnderTest(now: day(9, 3), settings: settings);
    await app.pump(tester);
    expect(find.text('رمضان كريم'), findsOneWidget);
    expect(find.text('اليوم ٣ من رمضان ١٤٤٨'), findsOneWidget);

    // This month's events are further down: the button brings them up.
    final events = find.text('غزوة بدر');
    final before = tester.getTopLeft(events).dy;
    await tester.tap(find.text('قصص هذا الشهر'));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(events).dy, lessThan(before));

    await tester.scrollUntilVisible(
      find.text('اقرأ في السيرة'),
      -200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('اقرأ في السيرة'));
    await tester.pumpAndSettle();
    expect(app.location, AppRoutes.seerahChapter('beginning-of-revelation'));
    app.router.go(AppRoutes.home);
    await tester.pumpAndSettle();

    await tester.tap(find.text('أخفِ حتى العام القادم'));
    await tester.pumpAndSettle();
    expect(find.text('رمضان كريم'), findsNothing);
    expect(settings.getString(SettingsKeys.ramadanHidden), '1448');
  });

  testApp('the hidden card stays hidden that year, and returns the next', (
    tester,
  ) async {
    final settings = MemorySettingsStore();
    await settings.setString(SettingsKeys.ramadanHidden, '1447');
    await AppUnderTest(now: day(10, 1), settings: settings).pump(tester);
    expect(find.text('عيد مبارك'), findsOneWidget);
  });

  testApp('the last ten and Eid link to their passages', (tester) async {
    tall(tester);
    final app = AppUnderTest(now: day(9, 23));
    await app.pump(tester);
    expect(find.text('العشر الأواخر'), findsOneWidget);
    await tester.tap(find.text('اقرأ في السيرة'));
    await tester.pumpAndSettle();
    expect(app.location, AppRoutes.seerahTopic('worship'));
  });

  testApp('the card turns the notifications on, once', (tester) async {
    tall(tester);
    final service = FakeReminderService()..granted = true;
    final settings = MemorySettingsStore();
    await AppUnderTest(
      now: day(9, 3),
      settings: settings,
      overrides: [reminderServiceProvider.overrideWithValue(service)],
    ).pump(tester);
    // The daily reminder is off, so they are too until chosen.
    expect(service.seasons, isNull);
    await tester.tap(find.text('نبّهني بالعشر الأواخر والعيد'));
    await tester.pumpAndSettle();
    expect(service.seasons!.map((n) => n.kind), SeasonNoticeKind.values);
    expect(service.requests, 0, reason: 'already allowed');
    expect(settings.getString(SettingsKeys.seasonNotices), 'on');
    expect(find.textContaining('سيصلك تنبيه'), findsOneWidget);
    expect(find.text('نبّهني بالعشر الأواخر والعيد'), findsNothing);
  });

  testApp('a Ramadan or Eid notification opens Home', (tester) async {
    final service = FakeReminderService();
    final app = AppUnderTest(
      overrides: [reminderServiceProvider.overrideWithValue(service)],
    );
    await app.pump(tester);
    app.router.go(AppRoutes.settings);
    await tester.pumpAndSettle();
    service.onSeasonTap!();
    await tester.pumpAndSettle();
    expect(app.location, AppRoutes.home);
  });

  group('the notifications', () {
    testApp('go with the daily reminder until chosen apart', (tester) async {
      final service = FakeReminderService()..granted = true;
      final app = AppUnderTest(
        now: DateTime(2026, 12, 10),
        overrides: [reminderServiceProvider.overrideWithValue(service)],
      );
      final controller = app.container.read(reminderProvider.notifier);
      await app.container.read(reminderProvider.future);
      expect(service.seasons, isNull);
      await controller.setEnabled(true);
      expect(service.seasons, hasLength(3));
      expect(service.seasons!.first.at, DateTime(2027, 2, 8, 9));
      expect(service.seasonCopy!.titles[SeasonNoticeKind.eid], 'عيد مبارك');
      expect(app.container.read(reminderProvider).requireValue.seasons, isTrue);

      await controller.setSeasons(false);
      expect(service.seasons, isNull);
      expect(service.scheduled, isNotNull, reason: 'the daily one stays');
      await controller.synchronize();
      expect(service.seasons, isNull, reason: 'off stays off');
    });

    testApp('ask for permission only when turned on', (tester) async {
      final service = FakeReminderService()..requestGrants = false;
      final app = AppUnderTest(
        overrides: [reminderServiceProvider.overrideWithValue(service)],
      );
      final controller = app.container.read(reminderProvider.notifier);
      await app.container.read(reminderProvider.future);
      expect(service.requests, 0);
      await controller.setSeasons(true);
      expect(service.requests, 1);
      expect(service.seasons, isNull);
      expect(
        app.container.read(reminderProvider).requireValue.seasons,
        isFalse,
      );
    });

    testApp('turned off in the system, they show as off', (tester) async {
      final service = FakeReminderService()..granted = true;
      final settings = MemorySettingsStore();
      final app = AppUnderTest(
        settings: settings,
        overrides: [reminderServiceProvider.overrideWithValue(service)],
      );
      final controller = app.container.read(reminderProvider.notifier);
      await app.container.read(reminderProvider.future);
      await controller.setSeasons(true);
      expect(service.seasons, isNotNull);
      service.granted = false;
      await controller.synchronize();
      expect(service.seasons, isNull);
      expect(settings.getString(SettingsKeys.seasonNotices), 'off');
    });
  });
}
