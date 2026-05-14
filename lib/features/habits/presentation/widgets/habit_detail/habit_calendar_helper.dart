import '../../../../../core/constants/habit_enums.dart';
import '../../../../../core/helpers/date_helper.dart';
import '../../../domain/entities/habit.dart';

class HabitCalendarHelper {
  final Habit habit;
  final DateTime displayMonth;

  const HabitCalendarHelper({required this.habit, required this.displayMonth});

  Map<String, int> get progressMap => {
    for (final p in habit.progress) p.date: p.value,
  };

  int get daysInMonth =>
      DateTime(displayMonth.year, displayMonth.month + 1, 0).day;

  int leadingBlanks(int weekStartDay) =>
      (DateTime(displayMonth.year, displayMonth.month, 1).weekday -
          weekStartDay +
          7) %
      7;

  int valueForDay(int d) =>
      progressMap[DateHelper.key(
        DateTime(displayMonth.year, displayMonth.month, d),
      )] ??
      0;

  bool completedForDay(int d) => valueForDay(d) >= habit.targetValue;

  bool isToday(int d) {
    if (habit.repeatType == HabitRepeatType.monthly) {
      return habit.monthlyDays?.contains(d) == true;
    }
    final now = DateTime.now();
    final isCalendarToday =
        displayMonth.year == now.year &&
        displayMonth.month == now.month &&
        d == now.day;
    if (!isCalendarToday) return false;
    if (habit.repeatType == HabitRepeatType.weekly) {
      return habit.activeDays.contains(now.weekday);
    }
    return true;
  }

  bool isActiveDay(int d) {
    switch (habit.repeatType) {
      case HabitRepeatType.daily:
        return true;
      case HabitRepeatType.weekly:
        return habit.activeDays.contains(
          DateTime(displayMonth.year, displayMonth.month, d).weekday,
        );
      case HabitRepeatType.monthly:
        return habit.monthlyDays?.contains(d) == true;
    }
  }
}
