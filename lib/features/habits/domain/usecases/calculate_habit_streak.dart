import '../../../../core/helpers/date_helper.dart';
import '../../../../core/helpers/habit_day_helper.dart';
import '../entities/habit.dart';
import 'streak_result.dart';

int _currentStreak(Habit habit, List<DateTime> dates) {
  int streak = 0;
  DateTime cursor = DateTime.now();
  while (true) {
    if (!isHabitActiveOn(habit, cursor)) {
      cursor = DateHelper.previousDay(cursor);
      continue;
    }
    if (!dates.any((d) => DateHelper.key(d) == DateHelper.key(cursor))) break;
    streak++;
    cursor = DateHelper.previousDay(cursor);
  }
  return streak;
}

int _longestStreak(Habit habit, List<DateTime> dates) {
  int longest = 0, current = 0;
  DateTime? previous;
  for (final date in dates) {
    if (previous == null) {
      current = 1;
    } else {
      final expected = DateHelper.previousDay(previous);
      current =
          (isHabitActiveOn(habit, expected) &&
              DateHelper.key(date) == DateHelper.key(expected))
          ? current + 1
          : 1;
    }
    if (current > longest) longest = current;
    previous = date;
  }
  return longest;
}

bool _aboutToBreak(Habit habit, List<DateTime> dates) {
  final today = DateTime.now();
  if (!isHabitActiveOn(habit, today)) return false;
  return !dates.any((d) => DateHelper.key(d) == DateHelper.key(today));
}

class CalculateHabitStreak {
  StreakResult call(Habit habit) {
    if (habit.progress.isEmpty) {
      return const StreakResult(current: 0, longest: 0, aboutToBreak: false);
    }
    final dates =
        habit.progress
            .where((e) => e.completed)
            .map((e) => DateHelper.parse(e.date))
            .toList()
          ..sort((a, b) => b.compareTo(a));
    return StreakResult(
      current: _currentStreak(habit, dates),
      longest: _longestStreak(habit, dates),
      aboutToBreak: _aboutToBreak(habit, dates),
    );
  }
}
