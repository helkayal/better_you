import '../../../../core/helpers/date_helper.dart';
import '../entities/habit.dart';

Habit resetTodayProgress({required Habit habit}) {
  final today = DateHelper.todayKey();
  final updatedProgress = habit.progress.where((e) => e.date != today).toList();
  return habit.copyWith(progress: updatedProgress);
}
