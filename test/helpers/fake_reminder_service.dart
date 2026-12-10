import 'dart:async';

import 'package:suhba/features/ramadan/domain/ramadan_season.dart';
import 'package:suhba/features/reminders/domain/reading_reminder.dart';

class FakeReminderService implements ReminderService {
  bool granted = false;
  bool requestGrants = true;
  bool launchTap = false;
  int requests = 0;
  int permissionChecks = 0;
  int schedules = 0;
  int cancellations = 0;
  int settingsOpened = 0;
  int scheduleFailures = 0;
  int cancelFailures = 0;
  Completer<bool>? permissionResult;
  ReadingReminder? scheduled;

  /// The words of the last reminder scheduled.
  ReminderCopy? copy;
  void Function()? onTap;
  void Function()? onSeasonTap;

  /// The Ramadan and Eid notifications scheduled, or null when none are.
  List<SeasonNotice>? seasons;
  SeasonCopy? seasonCopy;
  @override
  bool get supported => true;
  @override
  Future<void> initialize(
    void Function() callback, {
    void Function()? onSeasonTap,
  }) async {
    onTap = callback;
    this.onSeasonTap = onSeasonTap;
    if (launchTap) {
      launchTap = false;
      callback();
    }
  }

  @override
  Future<bool> permissionGranted() async {
    permissionChecks++;
    return granted;
  }

  @override
  Future<bool> requestPermission() async {
    requests++;
    granted = permissionResult == null
        ? requestGrants
        : await permissionResult!.future;
    return granted;
  }

  @override
  Future<void> openSettings() async {
    settingsOpened++;
  }

  @override
  Future<void> schedule(ReadingReminder settings, ReminderCopy copy) async {
    schedules++;
    if (scheduleFailures > 0) {
      scheduleFailures--;
      throw StateError('schedule failed');
    }
    scheduled = settings;
    this.copy = copy;
  }

  @override
  Future<void> cancel() async {
    cancellations++;
    if (cancelFailures > 0) {
      cancelFailures--;
      throw StateError('cancel failed');
    }
    scheduled = null;
  }

  @override
  Future<void> scheduleSeasons(
    List<SeasonNotice> notices,
    SeasonCopy copy,
  ) async {
    seasons = notices;
    seasonCopy = copy;
  }

  @override
  Future<void> cancelSeasons() async => seasons = null;

  @override
  void dispose() {
    onTap = null;
    onSeasonTap = null;
  }
}
