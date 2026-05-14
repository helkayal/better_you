import '../../features/habits/domain/entities/habit.dart';

abstract class HabitNotificationPort {
  Future<void> scheduleHabitNotification(Habit habit);
  Future<void> cancelNotification(String habitId);
}
