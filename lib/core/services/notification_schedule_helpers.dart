import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../features/habits/domain/entities/habit.dart';
import '../constants/habit_enums.dart';
import '../constants/app_strings.dart';
import 'notification_helpers.dart';
import 'notification_time_helper.dart';

Future<void> scheduleWeeklyNotification(
  FlutterLocalNotificationsPlugin plugin,
  Habit habit,
  tz.TZDateTime initial,
  bool skipToday,
) async {
  final isDaily = habit.repeatType == HabitRepeatType.daily;
  final titleKey = isDaily
      ? AppStrings.notificationDailyTitle
      : AppStrings.notificationWeeklyTitle;
  final bodyKey = isDaily
      ? AppStrings.notificationDailyBody
      : AppStrings.notificationWeeklyBody;
  final now = DateTime.now();
  for (int day in habit.activeDays) {
    if (skipToday && day == now.weekday) continue;
    await plugin.zonedSchedule(
      id: generateNotificationId(habit.id, day),
      title: titleKey.tr(),
      body: '${habit.icon} ${bodyKey.tr(namedArgs: {'name': habit.name})}',
      scheduledDate: NotificationTimeHelper.nextInstanceOfWeekday(initial, day),
      notificationDetails: isDaily
          ? NotificationChannels.daily
          : NotificationChannels.weekly,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
      payload: habit.id,
    );
  }
}

Future<void> scheduleMonthlyNotification(
  FlutterLocalNotificationsPlugin plugin,
  Habit habit,
  int hour,
  int minute,
  bool skipToday,
) async {
  if (habit.monthlyDays == null || habit.monthlyDays!.isEmpty) return;
  final now = DateTime.now();
  for (int day in habit.monthlyDays!) {
    if (skipToday && day == now.day) continue;
    await plugin.zonedSchedule(
      id: generateNotificationId(habit.id, day + 100),
      title: AppStrings.notificationMonthlyTitle.tr(),
      body:
          '${habit.icon} ${AppStrings.notificationMonthlyBody.tr(namedArgs: {'name': habit.name})}',
      scheduledDate: NotificationTimeHelper.nextInstanceOfMonth(
        day,
        hour,
        minute,
        skipToday: skipToday,
      ),
      notificationDetails: NotificationChannels.monthly,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.dayOfMonthAndTime,
      payload: habit.id,
    );
  }
}
