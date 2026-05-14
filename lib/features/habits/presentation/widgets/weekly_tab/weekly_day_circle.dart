import 'package:flutter/material.dart';
import '../../../../../../core/widgets/habit_day_circle.dart';

class WeeklyDayCircle extends StatelessWidget {
  final bool isActive;
  final bool isCompleted;
  final int colorValue;
  final String label;

  const WeeklyDayCircle({
    super.key,
    required this.isActive,
    required this.isCompleted,
    required this.colorValue,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    return Column(
      spacing: 4,
      children: [
        HabitDayCircle(
          width: 25 * textScale,
          height: 25 * textScale,
          isActive: isActive,
          isCompleted: isCompleted,
          habitColor: Color(colorValue),
          borderWidth: 1.8,
        ),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
