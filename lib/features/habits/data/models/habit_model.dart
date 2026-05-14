import '../../domain/entities/habit.dart';
import '../../../../core/constants/habit_enums.dart';
import 'habit_progress_model.dart';

class HabitModel extends Habit {
  const HabitModel({
    required super.id,
    required super.name,
    required super.description,
    required super.colorValue,
    required super.icon,
    required super.order,
    required super.trackType,
    required super.targetValue,
    required super.targetUnit,
    required super.repeatType,
    required super.activeDays,
    super.monthlyDays,
    required super.reminderEnabled,
    super.reminderTime,
    required super.progress,
    required super.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'description': description,
    'colorValue': colorValue,
    'icon': icon,
    'order': order,
    'trackType': trackType.name,
    'targetValue': targetValue,
    'targetUnit': targetUnit,
    'repeatType': repeatType.name,
    'activeDays': activeDays,
    'monthlyDays': monthlyDays,
    'reminderEnabled': reminderEnabled,
    'reminderTime': reminderTime,
    'progress': progress.map((e) => (e as HabitProgressModel).toMap()).toList(),
    'createdAt': createdAt,
  };

  factory HabitModel.fromMap(Map map) {
    return HabitModel(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      colorValue: map['colorValue'],
      icon: map['icon'],
      order: map['order'],
      trackType: HabitTrackType.values.byName(map['trackType']),
      targetValue: map['targetValue'],
      targetUnit: map['targetUnit'],
      repeatType: HabitRepeatType.values.byName(map['repeatType']),
      activeDays: List<int>.from(map['activeDays']),
      monthlyDays: map['monthlyDays'] != null
          ? List<int>.from(map['monthlyDays'])
          : (map['monthlyDay'] != null ? [map['monthlyDay']] : null),
      reminderEnabled: map['reminderEnabled'] ?? false,
      reminderTime: map['reminderTime'],
      progress:
          (map['progress'] as List?)
              ?.map((e) => HabitProgressModel.fromMap(Map.from(e)))
              .toList() ??
          [],
      createdAt: map['createdAt'],
    );
  }
}
