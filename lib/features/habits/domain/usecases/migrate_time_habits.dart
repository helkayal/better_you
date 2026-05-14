import '../../domain/entities/habit.dart';
import '../../../../core/constants/habit_enums.dart';

({List<Habit> habits, bool migrated}) migrateTimeHabits(List<Habit> habits) {
  bool migrated = false;
  final updated = habits.map((h) {
    if (h.trackType == HabitTrackType.time &&
        h.targetUnit.toLowerCase().contains('min') &&
        h.targetValue < 1440) {
      migrated = true;
      return Habit(
        id: h.id,
        name: h.name,
        description: h.description,
        colorValue: h.colorValue,
        icon: h.icon,
        order: h.order,
        trackType: h.trackType,
        targetValue: h.targetValue * 60,
        targetUnit: h.targetUnit,
        repeatType: h.repeatType,
        activeDays: h.activeDays,
        monthlyDays: h.monthlyDays,
        reminderEnabled: h.reminderEnabled,
        reminderTime: h.reminderTime,
        progress: h.progress
            .map(
              (p) => HabitProgress(
                date: p.date,
                value: p.value * 60,
                completed: p.completed,
              ),
            )
            .toList(),
        createdAt: h.createdAt,
      );
    }
    return h;
  }).toList();

  return (habits: updated, migrated: migrated);
}
