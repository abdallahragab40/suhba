import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/settings/presentation/reading_settings.dart';
import 'package:suhba/features/settings/presentation/settings_storage_notice.dart';

import '../../helpers/app_harness.dart';

void main() {
  late MemorySettingsStore saved;
  late bool broken;
  late TemporarySettingsStore store;

  setUp(() {
    saved = MemorySettingsStore();
    broken = true;
    store = TemporarySettingsStore(
      () async => broken ? throw StateError('no storage') : saved,
    );
  });

  test('what is saved wins; what never was is taken over', () async {
    await saved.setDouble(SettingsKeys.quizBest('mixed'), 10);
    await saved.setString(SettingsKeys.supportUnfinished, '');
    await store.setDouble(SettingsKeys.quizBest('mixed'), 3);
    await store.setString(SettingsKeys.haptics, 'off');
    await store.setDouble(SettingsKeys.readingTextSize, 22);
    await store.setString(SettingsKeys.supportUnfinished, 'gift|1');

    await expectLater(store.retry(), throwsStateError);
    expect(store.temporary, isTrue);
    expect(store.getDouble(SettingsKeys.quizBest('mixed')), 3);

    broken = false;
    await store.retry();
    expect(store.temporary, isFalse);
    expect(store.getDouble(SettingsKeys.quizBest('mixed')), 10);
    expect(saved.getString(SettingsKeys.haptics), 'off');
    expect(saved.getDouble(SettingsKeys.readingTextSize), 22);
    // A payment opened meanwhile must still be finished.
    expect(saved.getString(SettingsKeys.supportUnfinished), 'gift|1');

    await store.setString(SettingsKeys.haptics, 'on');
    expect(saved.getString(SettingsKeys.haptics), 'on');
  });

  testApp('the reader is told, can read, and gets the settings back', (
    tester,
  ) async {
    unawaited(saved.setDouble(SettingsKeys.readingTextSize, 26));
    final app = AppUnderTest(settings: store);
    await app.pump(tester);
    final notice = find.textContaining('تعذّر فتح إعداداتك المحفوظة');
    expect(notice, findsOneWidget, reason: 'on Home');

    unawaited(app.router.push(AppRoutes.section('umar', 'umar.virtues')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(app.location, AppRoutes.section('umar', 'umar.virtues'));

    app.router.go(AppRoutes.settings);
    await tester.pumpAndSettle();
    expect(notice, findsOneWidget, reason: 'in Settings');
    await tester.tap(find.text('إعادة المحاولة'));
    await tester.pumpAndSettle();
    expect(notice, findsOneWidget);
    expect(
      find.text('ما زال فتح الإعدادات المحفوظة متعذّرًا.'),
      findsOneWidget,
    );

    broken = false;
    ScaffoldMessenger.of(tester.element(notice)).clearSnackBars();
    await tester.tap(find.text('إعادة المحاولة'));
    await tester.pumpAndSettle();
    expect(notice, findsNothing);
    expect(find.text('عادت إعداداتك المحفوظة.'), findsOneWidget);
    expect(app.container.read(readingTextSizeProvider), 26);
  });

  testApp('nothing is said while the settings are saved', (tester) async {
    await AppUnderTest().pump(tester);
    expect(find.byType(SettingsStorageNotice), findsOneWidget);
    expect(find.textContaining('تعذّر فتح إعداداتك'), findsNothing);
  });
}
