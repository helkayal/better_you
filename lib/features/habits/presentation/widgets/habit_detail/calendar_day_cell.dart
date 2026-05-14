import 'package:flutter/material.dart';

import '../../../../../../core/widgets/habit_day_circle.dart';

class CalendarDayCell extends StatelessWidget {
  final int day;
  final bool isToday;
  final bool isActive;
  final bool isCompleted;
  final int value;
  final Color habitColor;
  final bool showDots;

  const CalendarDayCell({
    super.key,
    required this.day,
    required this.isToday,
    required this.isActive,
    required this.isCompleted,
    required this.value,
    required this.habitColor,
    this.showDots = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasDots = value > 0;
    final dotCount = value.clamp(0, 5);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: HabitDayCircle(
            isActive: isActive,
            isCompleted: isCompleted,
            isHighlighted: isToday,
            habitColor: habitColor,
            width: 36,
            height: 36,
            child: Text(
              '$day',
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: isToday || isCompleted
                    ? FontWeight.bold
                    : FontWeight.normal,
                color: isCompleted
                    ? Colors.white
                    : (isToday || isActive)
                    ? habitColor
                    : theme.colorScheme.onSurface,
              ),
            ),
          ),
        ),

        if (showDots && hasDots)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              dotCount,
              (_) => Container(
                width: 4,
                height: 4,
                margin: const EdgeInsets.symmetric(horizontal: 1),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: habitColor,
                ),
              ),
            ),
          )
        else
          const SizedBox(height: 6),
      ],
    );
  }
}
