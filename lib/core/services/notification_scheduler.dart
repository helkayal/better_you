import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../features/habits/domain/entities/habit.dart';
import '../constants/habit_enums.dart';
import '../helpers/date_helper.dart';
import 'notification_helpers.dart';
import 'notification_schedule_helpers.dart';

class NotificationScheduler {
  final FlutterLocalNotificationsPlugin plugin;
  const NotificationScheduler(this.plugin);

  Future<void> schedule(Habit habit) async {
    await cancel(habit.id);
    if (!habit.reminderEnabled) return;
    final time = parseReminderTime(habit.reminderTime);
    final skipToday = isHabitCompletedToday(habit, DateHelper.todayKey());
    final scheduledDate = buildScheduledDate(
      time.hour,
      time.minute,
      skipToday: skipToday,
    );
    switch (habit.repeatType) {
      case HabitRepeatType.daily:
      case HabitRepeatType.weekly:
        await scheduleWeeklyNotification(
          plugin,
          habit,
          scheduledDate,
          skipToday,
        );
      case HabitRepeatType.monthly:
        await scheduleMonthlyNotification(
          plugin,
          habit,
          time.hour,
          time.minute,
          skipToday,
        );
    }
  }

  Future<void> cancel(String habitId) async {
    await Future.wait([
      plugin.cancel(id: generateNotificationId(habitId)),
      for (int d = 1; d <= 7; d++)
        plugin.cancel(id: generateNotificationId(habitId, d)),
      for (int d = 1; d <= 31; d++)
        plugin.cancel(id: generateNotificationId(habitId, d + 100)),
    ]);
  }
}
