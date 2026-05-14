import '../../features/habits/domain/entities/habit.dart';
import '../constants/habit_enums.dart';

bool isHabitActiveOn(Habit habit, DateTime date) {
  return switch (habit.repeatType) {
    HabitRepeatType.daily => true,
    HabitRepeatType.weekly => habit.activeDays.contains(date.weekday),
    HabitRepeatType.monthly => habit.monthlyDays?.contains(date.day) == true,
  };
}
