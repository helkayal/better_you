import 'package:uuid/uuid.dart';
import 'habit.dart';

extension HabitFactory on Habit {
  Habit copyWithGeneratedId() {
    return Habit(
      id: const Uuid().v4(),
      name: name,
      description: description,
      colorValue: colorValue,
      icon: icon,
      order: order,
      trackType: trackType,
      targetValue: targetValue,
      targetUnit: targetUnit,
      repeatType: repeatType,
      activeDays: activeDays,
      monthlyDays: monthlyDays,
      reminderEnabled: reminderEnabled,
      reminderTime: reminderTime,
      progress: progress,
      createdAt: DateTime.now().toIso8601String(),
    );
  }
}
