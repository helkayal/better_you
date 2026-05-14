import '../../../../core/constants/habit_enums.dart';
import '../../../../core/helpers/date_helper.dart';
import '../entities/habit.dart';

class HabitProgressResult {
  final int done;
  final int target;
  final bool completed;

  HabitProgressResult({
    required this.done,
    required this.target,
    required this.completed,
  });
}

class CalculateHabitProgress {
  HabitProgressResult today(Habit habit) {
    final todayKey = DateHelper.todayKey();

    final record = habit.progress.where((e) => e.date == todayKey).toList();

    if (record.isEmpty) {
      return HabitProgressResult(
        done: 0,
        target: habit.targetValue,
        completed: false,
      );
    }

    final value = record.first.value;

    return HabitProgressResult(
      done: value,
      target: habit.targetValue,
      completed: value >= habit.targetValue,
    );
  }

  HabitProgressResult weekly(
    Habit habit, {
    int weekStartDay = DateTime.monday,
  }) {
    final now = DateTime.now();

    final weeklyRecords = habit.progress.where((e) {
      final date = DateTime.parse(e.date);
      return DateHelper.isSameWeek(date, now, weekStartDay: weekStartDay);
    }).toList();

    final done = weeklyRecords.fold<int>(0, (sum, e) => sum + e.value);

    final target = habit.targetValue * habit.activeDays.length;

    return HabitProgressResult(
      done: done,
      target: target,
      completed: done >= target,
    );
  }

  HabitProgressResult monthly(Habit habit) {
    final now = DateTime.now();

    final monthlyRecords = habit.progress.where((e) {
      final date = DateTime.parse(e.date);
      return DateHelper.isSameMonth(date, now);
    }).toList();

    final done = monthlyRecords.fold<int>(0, (sum, e) => sum + e.value);

    int target;

    if (habit.repeatType == HabitRepeatType.monthly &&
        habit.monthlyDays != null &&
        habit.monthlyDays!.isNotEmpty) {
      target = habit.targetValue * habit.monthlyDays!.length;
    } else {
      final days = DateHelper.daysInCurrentMonth();

      final int activeDaysCount;
      if (habit.repeatType == HabitRepeatType.daily) {
        activeDaysCount = days.length;
      } else {
        activeDaysCount = days
            .where((d) => habit.activeDays.contains(d.weekday))
            .length;
      }

      target = habit.targetValue * activeDaysCount;
    }

    return HabitProgressResult(
      done: done,
      target: target,
      completed: done >= target,
    );
  }
}
