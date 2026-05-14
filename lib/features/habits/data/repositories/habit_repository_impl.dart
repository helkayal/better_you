import '../../domain/entities/habit.dart';
import '../../domain/repositories/habit_repository.dart';
import '../datasources/habit_local_datasource.dart';
import '../models/habit_model.dart';
import '../models/habit_progress_model.dart';

class HabitRepositoryImpl implements HabitRepository {
  final HabitLocalDatasource local;

  HabitRepositoryImpl(this.local);

  @override
  Future<List<Habit>> getHabits() async {
    return local.getHabits();
  }

  @override
  Future<void> addHabit(Habit habit) async {
    local.addHabit(_mapToModel(habit));
  }

  @override
  Future<void> updateHabit(Habit habit) async {
    local.updateHabit(_mapToModel(habit));
  }

  @override
  Future<void> deleteHabit(String habitId) async {
    local.deleteHabit(habitId);
  }

  HabitModel _mapToModel(Habit habit) {
    return HabitModel(
      id: habit.id,
      name: habit.name,
      description: habit.description,
      colorValue: habit.colorValue,
      icon: habit.icon,
      order: habit.order,
      trackType: habit.trackType,
      targetValue: habit.targetValue,
      targetUnit: habit.targetUnit,
      repeatType: habit.repeatType,
      activeDays: habit.activeDays,
      monthlyDays: habit.monthlyDays,
      reminderEnabled: habit.reminderEnabled,
      reminderTime: habit.reminderTime,
      progress: habit.progress
          .map(
            (e) => HabitProgressModel(
              date: e.date,
              value: e.value,
              completed: e.completed,
            ),
          )
          .toList(),
      createdAt: habit.createdAt,
    );
  }
}
