import 'package:equatable/equatable.dart';
import '../../../../core/constants/habit_enums.dart';

class Habit extends Equatable {
  final String id;
  final String name;
  final String description;

  final int colorValue;
  final String icon;
  final int order;

  final HabitTrackType trackType;
  final int targetValue;
  final String targetUnit;

  final HabitRepeatType repeatType;
  final List<int> activeDays;
  final List<int>? monthlyDays;

  final bool reminderEnabled;
  final String? reminderTime;

  final List<HabitProgress> progress;

  final String createdAt;

  const Habit({
    required this.id,
    required this.name,
    required this.description,
    required this.colorValue,
    required this.icon,
    required this.order,
    required this.trackType,
    required this.targetValue,
    required this.targetUnit,
    required this.repeatType,
    required this.activeDays,
    this.monthlyDays,
    required this.reminderEnabled,
    this.reminderTime,
    required this.progress,
    required this.createdAt,
  });

  Habit copyWith({
    String? id,
    String? name,
    String? description,
    int? colorValue,
    String? icon,
    int? order,
    HabitTrackType? trackType,
    int? targetValue,
    String? targetUnit,
    HabitRepeatType? repeatType,
    List<int>? activeDays,
    List<int>? monthlyDays,
    bool? reminderEnabled,
    String? reminderTime,
    List<HabitProgress>? progress,
    String? createdAt,
  }) => Habit(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    colorValue: colorValue ?? this.colorValue,
    icon: icon ?? this.icon,
    order: order ?? this.order,
    trackType: trackType ?? this.trackType,
    targetValue: targetValue ?? this.targetValue,
    targetUnit: targetUnit ?? this.targetUnit,
    repeatType: repeatType ?? this.repeatType,
    activeDays: activeDays ?? this.activeDays,
    monthlyDays: monthlyDays ?? this.monthlyDays,
    reminderEnabled: reminderEnabled ?? this.reminderEnabled,
    reminderTime: reminderTime ?? this.reminderTime,
    progress: progress ?? this.progress,
    createdAt: createdAt ?? this.createdAt,
  );

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    colorValue,
    icon,
    order,
    trackType,
    targetValue,
    targetUnit,
    repeatType,
    activeDays,
    monthlyDays,
    reminderEnabled,
    reminderTime,
    progress,
    createdAt,
  ];
}

class HabitProgress extends Equatable {
  final String date;
  final int value;
  final bool completed;

  const HabitProgress({
    required this.date,
    required this.value,
    required this.completed,
  });

  @override
  List<Object?> get props => [date, value, completed];
}
