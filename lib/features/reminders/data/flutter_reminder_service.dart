import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:suhba/features/ramadan/domain/ramadan_season.dart';
import 'package:suhba/features/reminders/domain/reading_reminder.dart';
import 'package:suhba/features/reminders/domain/reminder_time.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Whether this platform has the daily reminder: Android and iOS. Where it
/// has none, the reminder's entries are not shown at all.
bool get remindersOnThisPlatform =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

/// Initialization never asks for permission. One stable ID replaces a previous time instead of adding alarms.
class FlutterReminderService implements ReminderService {
  FlutterReminderService({
    FlutterLocalNotificationsPlugin? plugin,
    DateTime Function()? clock,
    Future<String> Function()? timezone,
  }) : _plugin = plugin ?? FlutterLocalNotificationsPlugin(),
       _clock = clock ?? DateTime.now,
       _timezone =
           timezone ??
           (() async => (await FlutterTimezone.getLocalTimezone()).identifier);

  static const notificationId = 7201;
  static const channelId = 'daily_reading_v1';
  static const payload = 'reading-reminder';

  /// Ramadan and Eid: one notification of each kind, each with its own ID.
  static const seasonIds = {
    SeasonNoticeKind.ramadan: 7211,
    SeasonNoticeKind.lastTen: 7212,
    SeasonNoticeKind.eid: 7213,
  };
  static const seasonChannelId = 'seasons_v1';
  static const seasonPayload = 'season';
  final FlutterLocalNotificationsPlugin _plugin;
  final DateTime Function() _clock;
  final Future<String> Function() _timezone;
  void Function()? _onTap;
  void Function()? _onSeasonTap;
  bool _initialized = false;
  bool _zonesReady = false;

  @override
  bool get supported => remindersOnThisPlatform;
  AndroidFlutterLocalNotificationsPlugin get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >()!;

  /// Null on Android.
  IOSFlutterLocalNotificationsPlugin? get _ios => _plugin
      .resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin
      >();

  @override
  Future<void> initialize(
    void Function() onTap, {
    void Function()? onSeasonTap,
  }) async {
    _onTap = onTap;
    _onSeasonTap = onSeasonTap;
    if (!supported || _initialized) return;
    final initialized = await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_stat_suhba'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: (response) {
        if (response.payload == payload) _onTap?.call();
        if (response.payload == seasonPayload) _onSeasonTap?.call();
      },
    );
    // On iOS the answer is whether permission was asked for and given here,
    // and it never is.
    if (_ios == null && initialized != true) {
      throw StateError('Could not initialize notifications');
    }
    _initialized = true;
    final launch = await _plugin.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp ?? false) {
      switch (launch?.notificationResponse?.payload) {
        case payload:
          _onTap?.call();
        case seasonPayload:
          _onSeasonTap?.call();
      }
    }
  }

  @override
  Future<bool> permissionGranted() async {
    if (!supported) return false;
    if (_ios case final ios?) {
      return (await ios.checkPermissions())?.isEnabled ?? false;
    }
    if (await _android.areNotificationsEnabled() != true) return false;
    final channels = await _android.getNotificationChannels();
    final channel = channels?.where((c) => c.id == channelId).firstOrNull;
    return channel == null || channel.importance != Importance.none;
  }

  @override
  Future<bool> requestPermission() async {
    if (!supported) return false;
    if (_ios case final ios?) {
      // The system asks once; after a refusal this returns at once, refused.
      return await ios.requestPermissions(alert: true, sound: true) ?? false;
    }
    await _android.requestNotificationsPermission();
    return permissionGranted();
  }

  @override
  Future<void> openSettings() async {
    final opened = await switch (_ios) {
      final ios? => ios.openAppNotificationSettings(),
      null => _android.openAppNotificationSettings(),
    };
    if (opened != true) {
      throw StateError('Could not open notification settings');
    }
  }

  @override
  Future<void> schedule(ReadingReminder settings, ReminderCopy copy) async {
    if (!supported || !_initialized) {
      throw StateError('Notifications are unavailable');
    }
    final location = await _location();
    await _plugin.zonedSchedule(
      id: notificationId,
      scheduledDate: nextReminderTime(
        location,
        _clock(),
        settings.hour,
        settings.minute,
      ),
      title: copy.title,
      body: copy.body,
      payload: payload,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          channelId,
          copy.channel,
          channelDescription: copy.channelDescription,
          icon: 'ic_stat_suhba',
          enableVibration: false,
          category: AndroidNotificationCategory.reminder,
        ),
      ),
    );
  }

  Future<tz.Location> _location() async {
    if (!_zonesReady) {
      tz_data.initializeTimeZones();
      _zonesReady = true;
    }
    return tz.getLocation(await _timezone());
  }

  @override
  Future<void> cancel() async {
    if (supported && _initialized) await _plugin.cancel(id: notificationId);
  }

  /// Once a year each: no repetition, so every start of the app (and a
  /// change of setting) schedules the next ones again.
  @override
  Future<void> scheduleSeasons(
    List<SeasonNotice> notices,
    SeasonCopy copy,
  ) async {
    if (!supported || !_initialized) {
      throw StateError('Notifications are unavailable');
    }
    final location = await _location();
    final now = tz.TZDateTime.from(_clock(), location);
    final wanted = {for (final n in notices) n.kind: n};
    for (final kind in SeasonNoticeKind.values) {
      final id = seasonIds[kind]!;
      final notice = wanted[kind];
      final at = notice == null
          ? null
          : tz.TZDateTime(
              location,
              notice.at.year,
              notice.at.month,
              notice.at.day,
              notice.at.hour,
            );
      if (at == null || !at.isAfter(now)) {
        await _plugin.cancel(id: id);
        continue;
      }
      await _plugin.zonedSchedule(
        id: id,
        scheduledDate: at,
        title: copy.titles[kind],
        body: copy.bodies[kind],
        payload: seasonPayload,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            seasonChannelId,
            copy.channel,
            channelDescription: copy.channelDescription,
            icon: 'ic_stat_suhba',
            enableVibration: false,
            category: AndroidNotificationCategory.event,
          ),
        ),
      );
    }
  }

  @override
  Future<void> cancelSeasons() async {
    if (!supported || !_initialized) return;
    for (final id in seasonIds.values) {
      await _plugin.cancel(id: id);
    }
  }

  @override
  void dispose() {
    _onTap = null;
    _onSeasonTap = null;
  }
}
