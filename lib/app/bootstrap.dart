import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/app/app.dart';
import 'package:suhba/app/font_licenses.dart';
import 'package:suhba/app/provider_retry.dart';
import 'package:suhba/core/analytics/analytics_service.dart';
import 'package:suhba/core/error/app_error_widget.dart';
import 'package:suhba/core/error/error_reporter.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/app_update/data/device_update_store.dart';
import 'package:suhba/features/app_update/presentation/update_providers.dart';
import 'package:suhba/features/narration/data/device_narration_player.dart';
import 'package:suhba/features/narration/presentation/narration_controller.dart';
import 'package:suhba/features/reminders/data/flutter_reminder_service.dart';
import 'package:suhba/features/reminders/presentation/reminder_providers.dart';
import 'package:suhba/features/support/data/device_support_store.dart';
import 'package:suhba/features/support/presentation/support_tile.dart';
import 'package:suhba/features/usage_data/presentation/usage_data_controller.dart';

/// Starts the app: installs the global error handlers
/// and runs [SuhbaApp] in a [ProviderScope].
///
/// Settings are loaded before the first frame (so the theme never flashes);
/// the database opens lazily on first use.
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  final analytics = AnalyticsService(deviceUsageBackend());
  installErrorHandlers(analytics);
  registerFontLicenses();

  final settings = await openSettingsStore(reporter: analytics);
  // Before the first frame, so that a crash while starting is reported too.
  // Firebase stays uninitialized for a reader who has not agreed.
  if (UsageChoice.of(settings) == UsageChoice.agreed) await analytics.enable();
  final support = DeviceSupportStore(settings);

  runApp(
    ProviderScope(
      retry: noAutomaticRetry,
      overrides: [
        settingsStoreProvider.overrideWithValue(settings),
        analyticsProvider.overrideWithValue(analytics),
        reminderServiceProvider.overrideWithValue(FlutterReminderService()),
        narrationPlayerProvider.overrideWithValue(DeviceNarrationPlayer()),
        supportStoreProvider.overrideWithValue(support),
        updateStoreProvider.overrideWithValue(const DeviceUpdateStore()),
      ],
      child: const SuhbaApp(),
    ),
  );
  unawaited(support.resume());
}

/// The device's saved settings or, if they cannot be opened (storage
/// unavailable, a corrupt preferences file), settings kept in memory: the
/// app still opens, with its defaults, says so and offers to try again
/// (`SettingsStorageNotice`). The failure is reported (printed in debug
/// builds).
@visibleForTesting
Future<SettingsStore> openSettingsStore({
  ErrorReporter reporter = const DebugErrorReporter(),
  Future<SettingsStore> Function() open = PrefsSettingsStore.open,
}) async {
  try {
    return await open();
  } on Object catch (error, stackTrace) {
    reporter.report(error, stackTrace, context: 'settings store');
    return TemporarySettingsStore(open);
  }
}

/// Routes framework and platform errors to [reporter] instead of crashing
/// or blanking the screen.
@visibleForTesting
void installErrorHandlers(ErrorReporter reporter) {
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    reporter.report(
      details.exception,
      details.stack,
      // Not `details.context`, which can quote what is on the screen.
      context: details.library ?? 'flutter',
    );
  };

  PlatformDispatcher.instance.onError = (error, stackTrace) {
    reporter.report(error, stackTrace, context: 'platform', fatal: true);
    return true; // Handled: keep the app running.
  };

  // Keep the debug red screen for developers; show a quiet placeholder to
  // users.
  if (kReleaseMode) {
    ErrorWidget.builder = (_) => const AppErrorWidget();
  }
}
