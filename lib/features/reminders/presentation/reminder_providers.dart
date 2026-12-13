import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/analytics/analytics_service.dart';
import 'package:suhba/core/database/database_provider.dart';
import 'package:suhba/core/format/display_formatter.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/home/presentation/daily_portion.dart';
import 'package:suhba/features/ramadan/domain/ramadan_season.dart';
import 'package:suhba/features/reminders/domain/reading_reminder.dart';
import 'package:suhba/features/settings/presentation/digit_style_controller.dart';

/// Bootstrap supplies the native implementation. Host tests have no platform
/// calls unless they explicitly override this with a fake service.
final reminderServiceProvider = Provider<ReminderService>(
  (ref) => const UnavailableReminderService(),
);

final reminderTapProvider = NotifierProvider<ReminderTapController, int>(
  ReminderTapController.new,
);

class ReminderTapController extends Notifier<int> {
  @override
  int build() => 0;
  void received() => state++;
}

/// A tap on a Ramadan or Eid notification: Home opens.
final seasonTapProvider = NotifierProvider<ReminderTapController, int>(
  ReminderTapController.new,
);

/// The words of the Ramadan and Eid notifications.
final seasonCopyProvider = Provider<SeasonCopy>((ref) {
  final l10n = lookupAppLocalizations(const Locale('ar'));
  return SeasonCopy(
    titles: {
      SeasonNoticeKind.ramadan: l10n.seasonRamadanTitle,
      SeasonNoticeKind.lastTen: l10n.seasonLastTenTitle,
      SeasonNoticeKind.eid: l10n.seasonEidTitle,
    },
    bodies: {
      SeasonNoticeKind.ramadan: l10n.seasonRamadanBody,
      SeasonNoticeKind.lastTen: l10n.seasonLastTenBody,
      SeasonNoticeKind.eid: l10n.seasonEidBody,
    },
    channel: l10n.seasonChannel,
    channelDescription: l10n.seasonChannelDescription,
  );
});

/// The reminder's words. Its body names today's portion when there is one
/// (review K1), the same item as Home's first card.
final reminderCopyProvider = Provider<ReminderCopy>((ref) {
  final l10n = lookupAppLocalizations(const Locale('ar'));
  final portion = ref.watch(dailyPortionProvider).value;
  final format = DisplayFormatter(l10n, ref.watch(digitStyleProvider));
  return ReminderCopy(
    title: l10n.reminderNotificationTitle,
    // Once today's chapters are read, the general wording.
    body: portion == null || portion is SeerahPortion && portion.doneForToday
        ? l10n.reminderNotificationBody
        : l10n.reminderPortionBody(
            portion.title.ar,
            l10n.storyReadingMinutes(
              portion.minutes,
              format.integer(portion.minutes),
            ),
          ),
    channel: l10n.reminderChannel,
    channelDescription: l10n.reminderChannelDescription,
  );
});

final reminderProvider =
    AsyncNotifierProvider<ReminderController, ReminderState>(
      ReminderController.new,
    );

class ReminderController extends AsyncNotifier<ReminderState>
    with WidgetsBindingObserver {
  late SettingsStore _store;
  late ReminderService _service;
  late ReminderCopy _copy;
  bool _alive = false;
  bool _ready = false;
  Future<void> _tail = Future.value();

  ReadingReminder _read() =>
      ReadingReminder.decode(_store.getString(SettingsKeys.readingReminder));
  Future<void> _save(ReadingReminder config) =>
      _store.setString(SettingsKeys.readingReminder, config.encode());
  ReminderState _view(ReadingReminder config, [ReminderIssue? issue]) =>
      ReminderState(
        settings: config,
        supported: _service.supported,
        issue: issue,
        seasons: _seasonsWanted(config),
      );

  /// Chosen on or off; until then they go with the daily reminder, so only
  /// a reader who has let Suhba send notifications gets them.
  bool _seasonsWanted(ReadingReminder config) =>
      switch (_store.getString(SettingsKeys.seasonNotices)) {
        'on' => true,
        'off' => false,
        _ => config.enabled,
      };

  /// Schedules or cancels the Ramadan and Eid notifications. A failure here
  /// leaves the daily reminder alone.
  Future<void> _syncSeasons(ReadingReminder config) async {
    try {
      final wanted = _seasonsWanted(config);
      final allowed = wanted && await _service.permissionGranted();
      if (allowed) {
        await _service.scheduleSeasons(
          upcomingSeasonNotices(ref.read(clockProvider)()),
          ref.read(seasonCopyProvider),
        );
        return;
      }
      await _service.cancelSeasons();
      // Notifications turned off in the system: shown as off here too, as
      // the daily reminder is.
      if (wanted && _store.getString(SettingsKeys.seasonNotices) == 'on') {
        await _store.setString(SettingsKeys.seasonNotices, 'off');
      }
    } on Object catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'reminders',
        ),
      );
    }
  }

  @override
  Future<ReminderState> build() async {
    _store = ref.watch(settingsStoreProvider);
    _service = ref.watch(reminderServiceProvider);
    // Listened to, not watched: rebuilding would dispose the service.
    // When today's portion changes, the scheduled reminder is renewed.
    _copy = ref.read(reminderCopyProvider);
    ref.listen(reminderCopyProvider, (_, next) {
      if (next.body == _copy.body && next.title == _copy.title) return;
      _copy = next;
      if (_ready && _service.supported) synchronize();
    });
    _alive = true;
    ref.onDispose(() {
      _alive = false;
      _ready = false;
      WidgetsBinding.instance.removeObserver(this);
      _service.dispose();
    });
    try {
      await _service.initialize(
        () {
          scheduleMicrotask(() {
            if (_alive) ref.read(reminderTapProvider.notifier).received();
          });
        },
        onSeasonTap: () {
          scheduleMicrotask(() {
            if (_alive) ref.read(seasonTapProvider.notifier).received();
          });
        },
      );
      final restored = await _restore();
      if (_alive) {
        _ready = true;
        WidgetsBinding.instance.addObserver(this);
      }
      return restored;
    } on Object {
      return _view(_read(), ReminderIssue.failed);
    }
  }

  Future<ReminderState> _restore() async {
    final daily = await _restoreDaily();
    if (_service.supported) await _syncSeasons(daily.settings);
    return _view(daily.settings, daily.issue);
  }

  Future<ReminderState> _restoreDaily() async {
    final config = _read();
    if (!_service.supported) return _view(config);
    final allowed = config.enabled || config.permissionRequested
        ? await _service.permissionGranted()
        : true;
    if (config.enabled && allowed) {
      try {
        await _service.schedule(config, _copy);
      } on Object {
        await _service.cancel();
        final off = config.copyWith(enabled: false);
        await _save(off);
        return _view(off, ReminderIssue.failed);
      }
      return _view(config);
    }
    await _service.cancel();
    final off = config.copyWith(enabled: false);
    if (config.enabled) await _save(off);
    return _view(off, !allowed ? ReminderIssue.denied : null);
  }

  /// Serialize resume/permission-dialog callbacks with user changes. Resuming
  /// while permission is being requested cannot restore an older off state.
  Future<void> _perform(Future<ReminderState> Function() action) {
    final job = _tail.then((_) async {
      if (!_alive || !state.hasValue) return;
      final current = state.requireValue;
      state = AsyncData(
        ReminderState(
          settings: current.settings,
          supported: current.supported,
          issue: current.issue,
          busy: true,
        ),
      );
      try {
        final next = await action();
        if (_alive) state = AsyncData(next);
      } on Object {
        if (_alive) state = AsyncData(_view(_read(), ReminderIssue.failed));
      }
    });
    _tail = job;
    return job;
  }

  Future<void> setEnabled(bool enabled) => _perform(() async {
    final was = _read().enabled;
    final next = await _setEnabled(enabled);
    if (next.settings.enabled != was) {
      ref.read(analyticsProvider).event(AnalyticsEvents.reminderChanged, {
        AnalyticsParams.state: was ? 'off' : 'on',
      });
    }
    // Unless chosen apart, Ramadan and Eid go with the daily reminder.
    if (_service.supported) await _syncSeasons(next.settings);
    return _view(next.settings, next.issue);
  });

  Future<ReminderState> _setEnabled(bool enabled) async {
    var config = _read();
    if (!_service.supported) return _view(config);
    if (!enabled) {
      // Do not claim off if cancellation fails.
      await _service.cancel();
      config = config.copyWith(enabled: false);
      await _save(config);
      return _view(config);
    }
    var allowed = await _service.permissionGranted();
    if (!allowed) {
      if (!config.permissionRequested) {
        config = config.copyWith(permissionRequested: true);
        // Persist before opening the OS dialog, even if the app is then
        // killed.
        await _save(config);
      }
      // Asked each time the reader turns the reminder on: the system
      // decides whether its dialog may still appear. Android shows it again
      // after one refusal and stops once the reader has refused twice; the
      // request then returns at once, still refused, and the page offers
      // the system settings instead.
      allowed = await _service.requestPermission();
    }
    if (!allowed) {
      await _service.cancel();
      config = config.copyWith(enabled: false);
      await _save(config);
      return _view(config, ReminderIssue.denied);
    }
    return _scheduleAndSave(config.copyWith(enabled: true));
  }

  /// Turns the Ramadan and Eid notifications on or off, asking for
  /// permission when it is needed, as the daily reminder does.
  Future<void> setSeasons(bool on) => _perform(() async {
    var config = _read();
    if (!_service.supported) return _view(config);
    if (on) {
      var allowed = await _service.permissionGranted();
      if (!allowed) {
        if (!config.permissionRequested) {
          config = config.copyWith(permissionRequested: true);
          await _save(config);
        }
        allowed = await _service.requestPermission();
      }
      if (!allowed) {
        await _store.setString(SettingsKeys.seasonNotices, 'off');
        await _service.cancelSeasons();
        return _view(config, ReminderIssue.denied);
      }
    }
    await _store.setString(SettingsKeys.seasonNotices, on ? 'on' : 'off');
    await _syncSeasons(config);
    return _view(config);
  });

  Future<ReminderState> _scheduleAndSave(ReadingReminder next) async {
    final previous = _read();
    try {
      await _service.schedule(next, _copy);
      await _save(next);
      return _view(next);
    } on Object {
      // Restore the old alarm when possible. A failed preference write must
      // not leave a newly enabled reminder that the app still describes as off.
      if (previous.enabled) {
        await _service.schedule(previous, _copy);
      } else {
        await _service.cancel();
      }
      rethrow;
    }
  }

  Future<void> setTime(int hour, int minute) => _perform(() async {
    RangeError.checkValueInInterval(hour, 0, 23, 'hour');
    RangeError.checkValueInInterval(minute, 0, 59, 'minute');
    final next = _read().copyWith(hour: hour, minute: minute);
    if (next.enabled) return _scheduleAndSave(next);
    await _save(next);
    return _view(next);
  });

  Future<void> synchronize() => _perform(_restore);
  Future<void> openSettings() => _perform(() async {
    await _service.openSettings();
    return _view(_read(), state.value?.issue);
  });
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_ready && _service.supported && state == AppLifecycleState.resumed) {
      synchronize();
    }
  }
}
