import 'package:flutter/material.dart';
import '../../../../../../core/widgets/habit_day_circle.dart';

class MonthDayCell extends StatelessWidget {
  final bool active;
  final bool completed;
  final int colorValue;

  const MonthDayCell({
    super.key,
    required this.active,
    required this.completed,
    required this.colorValue,
  });

  @override
  Widget build(BuildContext context) {
    return HabitDayCircle(
      isActive: active,
      isCompleted: completed,
      habitColor: Color(colorValue),
      borderWidth: 1.5,
    );
  }
}
