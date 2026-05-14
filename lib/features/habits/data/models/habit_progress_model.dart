import '../../domain/entities/habit.dart';

class HabitProgressModel extends HabitProgress {
  const HabitProgressModel({
    required super.date,
    required super.value,
    required super.completed,
  });

  Map<String, dynamic> toMap() => {
    'date': date,
    'value': value,
    'completed': completed,
  };

  factory HabitProgressModel.fromMap(Map map) {
    return HabitProgressModel(
      date: map['date'],
      value: map['value'],
      completed: map['completed'],
    );
  }
}
