import 'package:flutter/material.dart';
import 'calendar_day_cell.dart';

class CalendarGridCell extends StatelessWidget {
  final int day;
  final int daysInMonth;
  final int leadingBlanks;
  final DateTime displayMonth;
  final Color habitColor;
  final bool Function(int) isToday;
  final bool Function(int) isActiveDay;
  final int Function(int) valueForDay;
  final bool Function(int) completedForDay;
  final bool showDots;

  const CalendarGridCell({
    super.key,
    required this.day,
    required this.daysInMonth,
    required this.leadingBlanks,
    required this.displayMonth,
    required this.habitColor,
    required this.isToday,
    required this.isActiveDay,
    required this.valueForDay,
    required this.completedForDay,
    this.showDots = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (day < 1 || day > daysInMonth) {
      final outDate = day < 1
          ? DateTime(displayMonth.year, displayMonth.month, day)
          : DateTime(
              displayMonth.year,
              displayMonth.month + 1,
              day - daysInMonth,
            );
      return Expanded(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Text(
              '${outDate.day}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.2),
              ),
            ),
          ),
        ),
      );
    }
    return Expanded(
      child: CalendarDayCell(
        day: day,
        isToday: isToday(day),
        isActive: isActiveDay(day),
        isCompleted: completedForDay(day),
        value: valueForDay(day),
        habitColor: habitColor,
        showDots: showDots,
      ),
    );
  }
}
