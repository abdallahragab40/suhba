// The daily reminder on iOS, delivered for real. Provisional permission is
// granted without a dialog, so this runs unattended:
//   flutter test integration_test/reminder_ios_test.dart -d <iOS simulator>
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:suhba/features/reminders/data/flutter_reminder_service.dart';
import 'package:suhba/features/reminders/domain/reading_reminder.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'a reminder is scheduled once, delivered and cancelled',
    (tester) async {
      await tester.pumpWidget(const MaterialApp(home: Scaffold()));
      final plugin = FlutterLocalNotificationsPlugin();
      final service = FlutterReminderService(plugin: plugin);
      await service.initialize(() {});
      // Starting the app never asks.
      expect(await service.permissionGranted(), isFalse);
      await plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()!
          .requestPermissions(alert: true, sound: true, provisional: true);

      const copy = ReminderCopy(
        title: 'تذكير',
        body: 'اختبار',
        channel: '',
        channelDescription: '',
      );
      final next = DateTime.now().add(const Duration(minutes: 1));
      final at = ReadingReminder(
        enabled: true,
        hour: next.hour,
        minute: next.minute,
      );
      await service.schedule(at, copy);
      await service.schedule(at, copy);
      expect(await plugin.pendingNotificationRequests(), hasLength(1));

      await tester.runAsync(
        () => Future<void>.delayed(const Duration(seconds: 65)),
      );
      final shown = await plugin.getActiveNotifications();
      expect(shown.map((n) => n.title), [copy.title]);

      await service.cancel();
      expect(await plugin.pendingNotificationRequests(), isEmpty);
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );
}
