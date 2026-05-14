import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import 'notification_time_helper.dart';
import '../../features/habits/domain/entities/habit.dart';
import '../constants/app_strings.dart';

class NotificationChannels {
  static NotificationDetails get daily => NotificationDetails(
    android: AndroidNotificationDetails(
      'daily_habit_channel',
      AppStrings.notificationChannelDailyName.tr(),
      channelDescription: AppStrings.notificationChannelDailyDesc.tr(),
      importance: Importance.high,
      priority: Priority.high,
      largeIcon: const DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
    ),
    iOS: const DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    ),
  );

  static NotificationDetails get weekly => NotificationDetails(
    android: AndroidNotificationDetails(
      'weekly_habit_channel',
      AppStrings.notificationChannelWeeklyName.tr(),
      channelDescription: AppStrings.notificationChannelWeeklyDesc.tr(),
      importance: Importance.high,
      priority: Priority.high,
      largeIcon: const DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
    ),
    iOS: const DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    ),
  );

  static NotificationDetails get monthly => NotificationDetails(
    android: AndroidNotificationDetails(
      'monthly_habit_channel',
      AppStrings.notificationChannelMonthlyName.tr(),
      channelDescription: AppStrings.notificationChannelMonthlyDesc.tr(),
      importance: Importance.high,
      priority: Priority.high,
      largeIcon: const DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
    ),
    iOS: const DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    ),
  );
}

({int hour, int minute}) parseReminderTime(String? reminderTime) {
  if (reminderTime != null && reminderTime.contains(':')) {
    final parts = reminderTime.split(':');
    return (
      hour: int.tryParse(parts[0]) ?? 9,
      minute: int.tryParse(parts[1]) ?? 0,
    );
  }
  return (hour: 9, minute: 0);
}

int generateNotificationId(String uuid, [int? index]) {
  final String input = index == null ? uuid : '${uuid}_$index';
  int hash = 0;
  for (int i = 0; i < input.length; i++) {
    hash = hash * 31 + input.codeUnitAt(i);
  }
  const maxId = 0x7FFFFFFF - 100;
  return hash.abs() % maxId;
}

bool isHabitCompletedToday(Habit habit, String todayStr) {
  if (habit.progress.isEmpty) return false;
  return habit.progress.any((p) => p.date == todayStr && p.completed == true);
}

tz.TZDateTime buildScheduledDate(
  int hour,
  int minute, {
  required bool skipToday,
}) {
  return NotificationTimeHelper.nextInstanceOfTime(
    hour,
    minute,
    skipToday: skipToday,
  );
}
