import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../features/habits/domain/entities/habit.dart';
import 'habit_notification_port.dart';
import 'notification_permission_service.dart';
import 'notification_scheduler.dart';

class NotificationService implements HabitNotificationPort {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static final StreamController<String> selectNotificationStream =
      StreamController<String>.broadcast();

  late final NotificationScheduler _scheduler = NotificationScheduler(_plugin);
  late final NotificationPermissionService _permissions =
      NotificationPermissionService(_plugin);

  Future<String?> getInitialPayload() async {
    final details = await _plugin.getNotificationAppLaunchDetails();
    if (details != null && details.didNotificationLaunchApp) {
      return details.notificationResponse?.payload;
    }
    return null;
  }

  Future<void> init() async {
    tz.initializeTimeZones();
    final tzInfo = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(tzInfo.identifier));

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    await _plugin.initialize(
      settings: const InitializationSettings(android: android, iOS: ios),
      onDidReceiveNotificationResponse: (details) {
        if (details.payload != null) {
          selectNotificationStream.add(details.payload!);
        }
      },
    );
  }

  @override
  Future<void> scheduleHabitNotification(Habit habit) =>
      _scheduler.schedule(habit);

  @override
  Future<void> cancelNotification(String habitId) => _scheduler.cancel(habitId);

  Future<bool> isPermissionGranted() => _permissions.isGranted();

  Future<bool> requestPermissions() => _permissions.request();
}
