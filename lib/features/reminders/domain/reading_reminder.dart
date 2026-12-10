import 'dart:convert';

import 'package:suhba/features/ramadan/domain/ramadan_season.dart';

/// One shared daily reminder. Stored as one preferences value, independently
/// of reading-data exports; importing progress never opts a device in.
class ReadingReminder {
  const ReadingReminder({
    this.enabled = false,
    this.hour = 21,
    this.minute = 0,
    this.permissionRequested = false,
  });
  final bool enabled;
  final int hour;
  final int minute;
  final bool permissionRequested;

  ReadingReminder copyWith({
    bool? enabled,
    int? hour,
    int? minute,
    bool? permissionRequested,
  }) => ReadingReminder(
    enabled: enabled ?? this.enabled,
    hour: hour ?? this.hour,
    minute: minute ?? this.minute,
    permissionRequested: permissionRequested ?? this.permissionRequested,
  );

  String encode() => jsonEncode({
    'version': 1,
    'enabled': enabled,
    'hour': hour,
    'minute': minute,
    'permissionRequested': permissionRequested,
  });

  static ReadingReminder decode(String? value) {
    if (value == null) return const ReadingReminder();
    try {
      final json = jsonDecode(value);
      if (json case {
        'version': 1,
        'enabled': final bool enabled,
        'hour': final int hour,
        'minute': final int minute,
        'permissionRequested': final bool asked,
      } when hour >= 0 && hour < 24 && minute >= 0 && minute < 60) {
        return ReadingReminder(
          enabled: enabled,
          hour: hour,
          minute: minute,
          permissionRequested: asked,
        );
      }
    } on FormatException {
      /* Invalid preferences never opt the device in. */
    }
    return const ReadingReminder();
  }
}

enum ReminderIssue { denied, failed }

class ReminderState {
  const ReminderState({
    required this.settings,
    required this.supported,
    this.issue,
    this.busy = false,
    this.seasons = false,
  });
  final ReadingReminder settings;

  /// Whether the Ramadan and Eid notifications are wanted.
  final bool seasons;
  final bool supported;
  final ReminderIssue? issue;
  final bool busy;
}

class ReminderCopy {
  const ReminderCopy({
    required this.title,
    required this.body,
    required this.channel,
    required this.channelDescription,
  });
  final String title;
  final String body;
  final String channel;
  final String channelDescription;
}

abstract interface class ReminderService {
  bool get supported;

  /// [onTap] for the daily reminder, [onSeasonTap] for Ramadan and Eid.
  Future<void> initialize(
    void Function() onTap, {
    void Function()? onSeasonTap,
  });
  Future<bool> permissionGranted();
  Future<bool> requestPermission();
  Future<void> openSettings();
  Future<void> schedule(ReadingReminder settings, ReminderCopy copy);
  Future<void> cancel();

  /// Replaces the Ramadan and Eid notifications with [notices].
  Future<void> scheduleSeasons(List<SeasonNotice> notices, SeasonCopy copy);
  Future<void> cancelSeasons();
  void dispose();
}

/// Tests and non-mobile bootstrap do not create a native notification client.
class UnavailableReminderService implements ReminderService {
  const UnavailableReminderService();
  @override
  bool get supported => false;
  @override
  Future<void> initialize(
    void Function() onTap, {
    void Function()? onSeasonTap,
  }) async {}
  @override
  Future<bool> permissionGranted() async => false;
  @override
  Future<bool> requestPermission() async => false;
  @override
  Future<void> openSettings() async {}
  @override
  Future<void> schedule(ReadingReminder settings, ReminderCopy copy) async {}
  @override
  Future<void> cancel() async {}
  @override
  Future<void> scheduleSeasons(
    List<SeasonNotice> notices,
    SeasonCopy copy,
  ) async {}
  @override
  Future<void> cancelSeasons() async {}
  @override
  void dispose() {}
}
