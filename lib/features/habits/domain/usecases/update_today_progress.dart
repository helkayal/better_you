import '../../../../core/helpers/date_helper.dart';
import '../entities/habit.dart';

Habit updateTodayProgress({required Habit habit, required int addValue}) {
  final today = DateHelper.todayKey();

  final updatedProgress = List<HabitProgress>.from(habit.progress);
  final existingIndex = updatedProgress.indexWhere((e) => e.date == today);

  if (existingIndex == -1) {
    updatedProgress.add(
      HabitProgress(
        date: today,
        value: addValue,
        completed: addValue >= habit.targetValue,
      ),
    );
  } else {
    final old = updatedProgress[existingIndex];
    final newValue = old.value + addValue;
    updatedProgress[existingIndex] = HabitProgress(
      date: today,
      value: newValue,
      completed: newValue >= habit.targetValue,
    );
  }

  return habit.copyWith(progress: updatedProgress);
}
