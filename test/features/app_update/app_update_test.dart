import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/app_update/data/device_update_store.dart';
import 'package:suhba/features/app_update/domain/app_update.dart';
import 'package:suhba/features/app_update/presentation/update_page.dart';
import 'package:suhba/features/app_update/presentation/update_providers.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/pump_app.dart';

class _FakeStore implements UpdateStore {
  _FakeStore(this.version, {this.opens = true});

  final FutureOr<String?> version;
  final bool opens;
  int opened = 0;
  int asked = 0;

  @override
  Future<String?> newerVersion() async {
    asked++;
    return version;
  }

  @override
  Future<bool> openStorePage() async {
    opened++;
    return opens;
  }
}

String _lookup(String version, {String minimum = '15.0'}) => jsonEncode({
  'resultCount': 1,
  'results': [
    {'version': version, 'minimumOsVersion': minimum},
  ],
});

void main() {
  setUpAll(loadAppFonts);

  group('the App Store answer', () {
    String? newer(
      String body, {
      String installed = '2.5.2',
      String system = '26.5',
    }) =>
        newerAppStoreVersion(body: body, installed: installed, system: system);

    test('names a newer version only', () {
      expect(newer(_lookup('2.5.3')), '2.5.3');
      expect(newer(_lookup('2.10.0')), '2.10.0');
      expect(newer(_lookup('2.5.2')), isNull);
      expect(newer(_lookup('2.5.0')), isNull, reason: 'a build under review');
      expect(newer(_lookup('2.6.0'), installed: '2.6'), isNull);
    });

    test('leaves out a version this iPhone cannot run', () {
      expect(newer(_lookup('3.0.0', minimum: '27.0')), isNull);
      expect(newer(_lookup('3.0.0', minimum: '26.5')), '3.0.0');
    });

    test('that is empty or unreadable announces nothing', () {
      expect(newer('{"resultCount":0,"results":[]}'), isNull);
      expect(newer('<html>'), isNull);
      expect(newer('[]'), isNull);
    });
  });

  test('a version is announced again after three days, a new one at once', () {
    final at = DateTime(2026, 12, 13, 9);
    final last = decodeUpdateNotice(
      encodeUpdateNotice((version: '12', at: at)),
    );
    bool announce(String version, Duration later) =>
        shouldAnnounceUpdate(version: version, last: last, now: at.add(later));
    expect(announce('12', const Duration(days: 2)), isFalse);
    expect(announce('12', const Duration(days: 3)), isTrue);
    expect(announce('12', const Duration(days: -1)), isTrue);
    expect(announce('13', const Duration(hours: 1)), isTrue);
    expect(decodeUpdateNotice('nonsense'), isNull);
    expect(decodeUpdateNotice(null), isNull);
  });

  group('asking the device', () {
    const store = DeviceUpdateStore();
    late List<String> calls;

    void answer(Object? Function(MethodCall call) reply) {
      calls = [];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(DeviceUpdateStore.channel, (call) async {
            calls.add(call.method);
            return reply(call);
          });
    }

    setUp(() {
      TestWidgetsFlutterBinding.ensureInitialized();
      PackageInfo.setMockInitialValues(
        appName: 'صُحبة',
        packageName: 'com.abdallahragab.suhba',
        version: '2.5.2',
        buildNumber: '11',
        buildSignature: '',
      );
    });
    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(DeviceUpdateStore.channel, null);
    });

    test('Android takes Google Play at its word', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      answer((_) => 12);
      expect(await store.newerVersion(), '12');
      expect(calls, ['availableVersionCode']);
      answer((_) => null);
      expect(await store.newerVersion(), isNull);
    });

    test('iOS compares the App Store with what is installed', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      answer((_) => {'body': _lookup('2.5.3'), 'system': '26.5'});
      expect(await store.newerVersion(), '2.5.3');
      expect(calls, ['lookup']);
      answer((_) => {'body': _lookup('2.5.2'), 'system': '26.5'});
      expect(await store.newerVersion(), isNull);
      answer((_) => null);
      expect(await store.newerVersion(), isNull, reason: 'offline');
    });

    for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
      test('a store that fails is silent (${platform.name})', () async {
        debugDefaultTargetPlatformOverride = platform;
        answer((_) => throw PlatformException(code: 'unavailable'));
        expect(await store.newerVersion(), isNull);
        expect(await store.openStorePage(), isFalse);
        answer((_) => true);
        expect(await store.openStorePage(), isTrue);
      });
    }
  });

  group('the page', () {
    Future<AppUnderTest> open(
      WidgetTester tester,
      UpdateStore store, {
      SettingsStore? settings,
      String location = AppRoutes.home,
      bool welcome = false,
      DateTime? now,
    }) async {
      final app = AppUnderTest(
        location: location,
        settings: settings,
        welcome: welcome,
        now: now,
        overrides: [updateStoreProvider.overrideWithValue(store)],
      );
      await app.pump(tester);
      return app;
    }

    const bothStores = TargetPlatformVariant({
      TargetPlatform.android,
      TargetPlatform.iOS,
    });

    void testWidgetsOnBoth(String description, WidgetTesterCallback body) =>
        testApp(description, (tester) async {
          for (final platform in bothStores.values) {
            debugDefaultTargetPlatformOverride = platform;
            try {
              await body(tester);
              await tester.pumpWidget(const SizedBox.shrink());
            } finally {
              debugDefaultTargetPlatformOverride = null;
            }
          }
        });

    testWidgetsOnBoth('opens over Home and names the right store', (
      tester,
    ) async {
      final android = defaultTargetPlatform == TargetPlatform.android;
      final store = _FakeStore('12');
      final app = await open(tester, store);
      expect(app.location, AppRoutes.update);
      expect(
        find.textContaining(android ? 'Google Play' : 'App Store'),
        findsOneWidget,
      );
      expect(
        find.textContaining(android ? 'App Store' : 'Google Play'),
        findsNothing,
      );
      await tester.tap(find.textContaining('حدّث من'));
      await tester.pumpAndSettle();
      expect(store.opened, 1);
    });

    testApp('«لاحقًا» returns to Home and holds for three days', (
      tester,
    ) async {
      final settings = MemorySettingsStore();
      final day = DateTime(2026, 12, 13, 9);
      final app = await open(
        tester,
        _FakeStore('12'),
        settings: settings,
        now: day,
      );
      await tester.tap(find.text('لاحقًا'));
      await tester.pumpAndSettle();
      expect(app.location, AppRoutes.home);

      Future<bool> announcedOn(String version, DateTime now) async {
        await tester.pumpWidget(const SizedBox.shrink());
        await open(tester, _FakeStore(version), settings: settings, now: now);
        return find.byType(UpdatePage).evaluate().isNotEmpty;
      }

      expect(await announcedOn('12', day.add(const Duration(days: 1))), false);
      expect(await announcedOn('13', day.add(const Duration(days: 1))), true);
      expect(await announcedOn('13', day.add(const Duration(days: 4))), true);
    });

    testApp('Back also counts as later', (tester) async {
      final settings = MemorySettingsStore();
      final app = await open(tester, _FakeStore('12'), settings: settings);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(app.location, AppRoutes.home);
      expect(settings.getString(SettingsKeys.updateNotice), startsWith('12|'));
    });

    testApp('after «لاحقًا» Settings still offers the update', (tester) async {
      final store = _FakeStore('12');
      final app = await open(tester, store);
      await tester.tap(find.text('لاحقًا'));
      await tester.pumpAndSettle();
      unawaited(app.router.push<void>(AppRoutes.settings));
      await tester.pumpAndSettle();
      await tester.tap(find.text('تحديث متاح'));
      await tester.pumpAndSettle();
      expect(store.opened, 1);
      expect(store.asked, 1, reason: 'the store is asked once a run');
    });

    testApp('Settings has no update row without a newer version', (
      tester,
    ) async {
      await open(tester, _FakeStore(null), location: AppRoutes.settings);
      expect(find.text('تحديث متاح'), findsNothing);
    });

    testApp('nothing opens without a newer version', (tester) async {
      final app = await open(tester, _FakeStore(null));
      expect(app.location, AppRoutes.home);
    });

    testApp('a late answer does not interrupt a reader', (tester) async {
      final late = Completer<String?>();
      final settings = MemorySettingsStore();
      final app = await open(
        tester,
        _FakeStore(late.future),
        settings: settings,
      );
      app.router.go(AppRoutes.seerah);
      await tester.pumpAndSettle();
      late.complete('12');
      await tester.pumpAndSettle();
      expect(app.location, AppRoutes.seerah);
      expect(settings.getString(SettingsKeys.updateNotice), isNull);
    });

    testApp('the welcome screens come first', (tester) async {
      await open(tester, _FakeStore('12'), welcome: true);
      expect(find.byType(UpdatePage), findsNothing);
    });

    testApp('says so when the store does not open', (tester) async {
      await open(tester, _FakeStore('12', opens: false));
      await tester.tap(find.textContaining('حدّث من'));
      await tester.pumpAndSettle();
      expect(find.textContaining('تعذّر فتح المتجر'), findsOneWidget);
    });

    for (final brightness in Brightness.values) {
      testApp('meets the accessibility guidelines (${brightness.name})', (
        tester,
      ) async {
        tester.platformDispatcher.platformBrightnessTestValue = brightness;
        addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
        final handle = tester.ensureSemantics();
        await open(tester, _FakeStore('12'));
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        handle.dispose();
      });
    }

    for (final (size, scale) in [
      (const Size(320, 568), 2.0),
      (const Size(844, 390), 1.0),
      (const Size(1024, 1366), 1.0),
    ]) {
      testApp('fits ${size.width}×${size.height} at text ×$scale', (
        tester,
      ) async {
        tester.view
          ..devicePixelRatio = 1
          ..physicalSize = size;
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, _FakeStore('12'));
        expect(tester.takeException(), isNull);
        expect(find.text('لاحقًا').hitTestable(), findsOneWidget);
        expect(find.textContaining('حدّث من').hitTestable(), findsOneWidget);
      });
    }
  });
}
