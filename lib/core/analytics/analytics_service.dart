import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/error/error_reporter.dart';
import 'package:suhba/firebase_options.dart';

/// Usage data and crash reports, sent to Firebase only after the reader has
/// agreed (lib/features/usage_data). This is the only file that may touch
/// Firebase (test/tool/no_network_test.dart); everything else goes through
/// [AnalyticsService]. What it sends is described to readers in
/// site/privacy.html and `aboutPrivacyBody`: keep them in step.

/// Every event the app logs.
abstract final class AnalyticsEvents {
  static const readingCompleted = 'reading_completed';
  static const narrationStarted = 'narration_started';
  static const filmStarted = 'film_started';
  static const journeyStarted = 'journey_started';
  static const journeyStepCompleted = 'journey_step_completed';
  static const journeyCompleted = 'journey_completed';
  static const quizStarted = 'quiz_started';
  static const quizCompleted = 'quiz_completed';
  static const reviewCompleted = 'review_completed';
  static const bookmarkAdded = 'bookmark_added';
  static const contentShared = 'content_shared';
  static const searchPerformed = 'search_performed';
  static const reminderChanged = 'reminder_changed';
  static const supportGiftResult = 'support_gift_result';
  static const updateStoreOpened = 'update_store_opened';
}

/// The details an event may carry.
abstract final class AnalyticsParams {
  static const contentType = 'content_type';

  /// The slug of something in the bundled content.
  static const contentId = 'content_id';
  static const journeyId = 'journey_id';
  static const mode = 'mode';
  static const scoreRange = 'score_range';
  static const cardsRange = 'cards_range';
  static const format = 'format';
  static const hasResults = 'has_results';
  static const state = 'state';
  static const outcome = 'outcome';
}

/// Screen names: fixed, whatever is open on the screen.
abstract final class AnalyticsScreens {
  static const filmFullScreen = 'film_full_screen';
  static const notFound = 'not_found';

  /// By route pattern (`GoRouterState.fullPath`).
  static const byRoute = {
    '/home': 'home',
    '/prophets': 'prophets',
    '/prophets/:pid': 'prophet_profile',
    '/prophets/:pid/sections/:sid': 'prophet_section',
    '/seerah': 'seerah',
    '/seerah/chapters/:chid': 'seerah_chapter',
    '/seerah/topics/:tid': 'seerah_topic',
    '/seerah/timeline': 'seerah_timeline',
    '/companions': 'companions',
    '/companions/:cid': 'companion_profile',
    '/companions/:cid/sections/:sid': 'companion_section',
    '/companions/:cid/timeline': 'companion_timeline',
    '/stories/:stid': 'story',
    '/stories/:stid/chapters/:chid': 'story_chapter',
    '/explore': 'explore',
    '/journeys': 'journeys',
    '/journeys/:jid': 'journey',
    '/journeys/:jid/steps/:sid': 'journey_step',
    '/review': 'review',
    '/review/learned': 'review_learned',
    '/quiz': 'quiz',
    '/quiz/:mode': 'quiz_round',
    '/search': 'search',
    '/glossary': 'glossary',
    '/relations': 'relations',
    '/events/:eid': 'event',
    '/places/:pid': 'place',
    '/visuals/:vid': 'visual',
    '/visit': 'visit',
    '/update': 'app_update',
    '/settings': 'settings',
    '/settings/library': 'library',
    '/settings/reminder': 'reminder',
    '/settings/history': 'reading_history',
    '/settings/sources': 'sources',
    '/settings/about': 'about',
  };

  /// The name for a route pattern; the full-screen copies of content routes
  /// (`ContentRouter`) are the same screens.
  static String ofRoute(String? pattern) =>
      byRoute[pattern?.replaceFirst(RegExp('^/content(?=/)'), '')] ?? notFound;
}

/// `seerahChapter` as `seerah_chapter`.
String analyticsName(Enum value) => value.name.replaceAllMapped(
  RegExp('[A-Z]'),
  (m) => '_${m[0]!.toLowerCase()}',
);

/// A quiz score as a range of percentages.
String analyticsScoreRange(int score, int total) =>
    switch (total == 0 ? 0 : score * 100 ~/ total) {
      < 40 => '0_39',
      < 70 => '40_69',
      < 100 => '70_99',
      _ => '100',
    };

/// How many cards a review had, as a range.
String analyticsCardsRange(int cards) => switch (cards) {
  <= 5 => '1_5',
  <= 10 => '6_10',
  <= 20 => '11_20',
  _ => 'over_20',
};

/// Where usage data goes once the reader has agreed.
abstract interface class UsageBackend {
  Future<void> start();

  /// Stops, and forgets what has not been sent and the install's identifier.
  Future<void> stop();
  Future<void> screen(String name);
  Future<void> event(String name, Map<String, String> params);
  Future<void> error(
    String error,
    StackTrace? stackTrace, {
    required String reason,
    required bool fatal,
  });
}

/// Overridden at start-up; without a backend (tests, other platforms) it
/// sends nothing and the reader is not asked.
final analyticsProvider = Provider<AnalyticsService>(
  (ref) => AnalyticsService(),
);

/// Holds everything back until [enable], which only the reader's consent
/// calls. Never throws: nothing in the app depends on it.
class AnalyticsService implements ErrorReporter {
  AnalyticsService([this._backend]);

  final UsageBackend? _backend;
  bool _on = false;
  String? _screen;
  Future<void> _switching = Future.value();

  bool get available => _backend != null;

  /// The screen in front, sent or not.
  String? get currentScreen => _screen;

  Future<void> enable() => _switch(true);
  Future<void> disable() {
    // At once: nothing more is sent while the backend stops.
    _on = false;
    return _switch(false);
  }

  Future<void> _switch(bool on) => _switching = _switching.then((_) async {
    final backend = _backend;
    if (backend == null) return;
    try {
      await (on ? backend.start() : backend.stop());
      _on = on;
      if (on && _screen != null) await backend.screen(_screen!);
    } on Object catch (error) {
      debugPrint('Usage data: $error');
    }
  });

  void screen(String name) {
    _screen = name;
    _send((backend) => backend.screen(name));
  }

  void event(String name, [Map<String, String> params = const {}]) {
    final safe = {
      for (final MapEntry(:key, :value) in params.entries)
        if (_isSafe(value)) key: value,
    };
    assert(safe.length == params.length, 'Not for analytics: $params');
    _send((backend) => backend.event(name, safe));
  }

  /// Only slugs and fixed words: whatever a reader typed, and any Arabic
  /// text, is refused.
  static bool _isSafe(String value) =>
      value.length <= 100 && RegExp(r'^[a-z0-9][a-z0-9_./-]*$').hasMatch(value);

  @override
  void report(
    Object error,
    StackTrace? stackTrace, {
    String? context,
    bool fatal = false,
  }) {
    const DebugErrorReporter().report(error, stackTrace, context: context);
    _send(
      (backend) => backend.error(
        _firstLine(error),
        stackTrace,
        reason: context ?? 'error',
        fatal: fatal,
      ),
    );
  }

  /// A FormatException quotes its source (a file the reader imported) and a
  /// database error its values, but only from their second line on.
  static String _firstLine(Object error) {
    final line = '$error'.split('\n').first;
    return line.length > 300 ? line.substring(0, 300) : line;
  }

  void _send(Future<void> Function(UsageBackend backend) send) {
    final backend = _backend;
    if (!_on || backend == null) return;
    unawaited(
      Future.sync(
        () => send(backend),
      ).catchError((Object error) => debugPrint('Usage data: $error')),
    );
  }
}

/// The backend for this build: Firebase in release builds, printing in the
/// others so that testing does not reach the figures. To see a debug build in
/// Firebase's DebugView: `--dart-define=FIREBASE_IN_DEBUG=true`.
UsageBackend? deviceUsageBackend() {
  final phone =
      defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS;
  if (kIsWeb || !phone) return null;
  return kReleaseMode || const bool.fromEnvironment('FIREBASE_IN_DEBUG')
      ? _FirebaseBackend()
      : _PrintingBackend();
}

/// Firebase is initialized only once the reader agrees. The plugin loads the
/// measurement library with the app all the same; the native defaults
/// (AndroidManifest.xml, Info.plist) keep it switched off until then, and the
/// advertising identifier and ad features off for good.
class _FirebaseBackend implements UsageBackend {
  FirebaseAnalytics get _analytics => FirebaseAnalytics.instance;
  FirebaseCrashlytics get _crashlytics => FirebaseCrashlytics.instance;

  @override
  Future<void> start() async {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }
    await _analytics.setConsent(
      analyticsStorageConsentGranted: true,
      adStorageConsentGranted: false,
      adUserDataConsentGranted: false,
      adPersonalizationSignalsConsentGranted: false,
    );
    await _analytics.setAnalyticsCollectionEnabled(true);
    await _crashlytics.setCrashlyticsCollectionEnabled(true);
  }

  @override
  Future<void> stop() async {
    if (Firebase.apps.isEmpty) return;
    await _analytics.setAnalyticsCollectionEnabled(false);
    await _crashlytics.setCrashlyticsCollectionEnabled(false);
    await _crashlytics.deleteUnsentReports();
    await _analytics.resetAnalyticsData();
  }

  @override
  Future<void> screen(String name) =>
      _analytics.logScreenView(screenName: name, screenClass: name);

  @override
  Future<void> event(String name, Map<String, String> params) =>
      _analytics.logEvent(name: name, parameters: params);

  @override
  Future<void> error(
    String error,
    StackTrace? stackTrace, {
    required String reason,
    required bool fatal,
  }) => _crashlytics.recordError(
    error,
    stackTrace,
    reason: reason,
    fatal: fatal,
    printDetails: false,
  );
}

class _PrintingBackend implements UsageBackend {
  @override
  Future<void> start() async => debugPrint('Usage data on (not sent: debug)');

  @override
  Future<void> stop() async => debugPrint('Usage data off');

  @override
  Future<void> screen(String name) async => debugPrint('screen $name');

  @override
  Future<void> event(String name, Map<String, String> params) async =>
      debugPrint('event $name $params');

  // The service has already printed it.
  @override
  Future<void> error(
    String error,
    StackTrace? stackTrace, {
    required String reason,
    required bool fatal,
  }) async {}
}
