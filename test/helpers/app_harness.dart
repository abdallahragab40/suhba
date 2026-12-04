import 'dart:async';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:meta/meta.dart';
import 'package:suhba/app/app.dart';
import 'package:suhba/app/opening/opening_cover.dart';
import 'package:suhba/app/provider_retry.dart';
import 'package:suhba/app/router/app_router.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/database/app_database.dart';
import 'package:suhba/core/database/database_provider.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/rating/presentation/rating_providers.dart';
import 'package:suhba/features/search/presentation/search_providers.dart';
import 'package:suhba/features/welcome/presentation/welcome_controller.dart';
import 'package:suhba/shared/content/providers.dart';

import 'content_bundle.dart';
import 'recording_rating.dart';

/// The whole app at [location], reading content from [bundle] (the
/// committed draft build by default).
class AppUnderTest {
  AppUnderTest({
    String location = AppRoutes.home,
    AssetBundle? bundle,
    AppDatabase? database,
    SettingsStore? settings,
    DateTime? now,
    DateTime Function()? clock,
    bool welcome = false,
    bool openingCover = false,
    List<Override> overrides = const [],
    RecordingRating? rating,
  }) : rating = rating ?? RecordingRating(),
       router = buildAppRouter(initialLocation: location),
       bundle = bundle ?? MemoryAssetBundle.builtContent(),
       database = database ?? AppDatabase(NativeDatabase.memory()) {
    // Each test opens its own in-memory database.
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    _live.add(this);
    container = ProviderContainer(
      retry: noAutomaticRetry,
      overrides: [
        appRouterProvider.overrideWithValue(router),
        assetBundleProvider.overrideWithValue(this.bundle),
        // The fake clock never delivers a background isolate's result.
        contentIsolateThresholdProvider.overrideWithValue(null),
        searchIsolateThresholdProvider.overrideWithValue(null),
        // The welcome screens have their own tests.
        welcomeEnabledProvider.overrideWithValue(welcome),
        // So has the opening screen.
        openingCoverEnabledProvider.overrideWithValue(openingCover),
        // No store in tests; ask at once rather than on a timer.
        ratingServiceProvider.overrideWithValue(this.rating),
        ratingPromptDelayProvider.overrideWithValue(Duration.zero),
        appDatabaseProvider.overrideWithValue(this.database),
        settingsStoreProvider.overrideWithValue(_followSystemTheme(settings)),
        // A fixed day, so the companion of the day is predictable.
        clockProvider.overrideWithValue(
          clock ?? () => now ?? DateTime(2026, 10, 9),
        ),
        // Test-specific overrides last, e.g. a failing repository.
        ...overrides,
      ],
    );
  }

  final GoRouter router;

  /// The rating requests the app made.
  final RecordingRating rating;
  final AssetBundle bundle;

  /// In-memory by default; pass one to keep data across two app runs.
  final AppDatabase database;
  late final ProviderContainer container;

  Widget get widget =>
      UncontrolledProviderScope(container: container, child: const SuhbaApp());

  /// Pumps the app and lets content load. Use inside [testApp], which
  /// disposes the app and closes its database when the test ends.
  Future<void> pump(WidgetTester tester) async {
    await tester.pumpWidget(widget);
    await tester.pumpAndSettle();
  }

  bool _disposed = false;

  Future<void> _dispose() async {
    if (_disposed) return;
    _disposed = true;
    container.dispose();
    router.dispose();
  }

  /// The location of the top-most route, including pushed routes.
  String get location => router.state.uri.toString();
}

final _live = <AppUnderTest>[];

/// A reader who has hidden the film at the top of the Companions page.
SettingsStore companionsFilmHidden() {
  final store = MemorySettingsStore();
  unawaited(store.setString(SettingsKeys.companionsFilmHidden, 'true'));
  return store;
}

/// Tests choose light or dark through the platform brightness, so under
/// test the app follows the system unless a test saved a theme itself.
/// (The app on a device opens in the light theme; see
/// `ThemeModeController.defaultMode`.)
SettingsStore _followSystemTheme(SettingsStore? settings) {
  final store = settings ?? MemorySettingsStore();
  if (store.getString(SettingsKeys.themeMode) == null) {
    unawaited(store.setString(SettingsKeys.themeMode, ThemeMode.system.name));
  }
  return store;
}

/// A widget test of the whole app. After [body] (pass or fail) the app is
/// unmounted, its providers disposed and its database closed, while still
/// on the test's fake clock, as Drift requires: closing in a tear-down
/// would wait on timers that never fire.
@isTest
void testApp(
  String description,
  Future<void> Function(WidgetTester tester) body, {
  Timeout? timeout,
}) {
  testWidgets(description, (tester) async {
    try {
      await body(tester);
    } finally {
      final apps = [..._live];
      _live.clear();
      if (apps.isNotEmpty) {
        await tester.pumpWidget(const SizedBox.shrink());
        for (final app in apps) {
          await app._dispose();
        }
        // Cancelling Drift streams schedules timers that close() waits for;
        // on the fake clock they only fire as time is pumped forward.
        for (final db in {for (final app in apps) app.database}) {
          var closed = false;
          unawaited(db.close().then((_) => closed = true));
          for (var i = 0; i < 50 && !closed; i++) {
            await tester.pump(const Duration(milliseconds: 20));
          }
        }
      }
    }
  }, timeout: timeout);
}
