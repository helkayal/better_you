import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:easy_localization/easy_localization.dart';

import 'calendar_month_nav.dart';
import 'calendar_week_header.dart';
import 'calendar_widgets.dart';

class CalendarCard extends StatelessWidget {
  const CalendarCard({
    super.key,
    required this.displayMonth,
    required this.daysInMonth,
    required this.leadingBlanks,
    required this.weekStartDay,
    required this.habitColor,
    required this.targetValue,
    required this.isToday,
    required this.isActiveDay,
    required this.valueForDay,
    required this.completedForDay,
    required this.onPrevMonth,
    required this.onNextMonth,
    this.showDots = true,
  });

  final DateTime displayMonth;
  final int daysInMonth;
  final int leadingBlanks;
  final int weekStartDay;
  final Color habitColor;
  final int targetValue;
  final bool Function(int day) isToday;
  final bool Function(int day) isActiveDay;
  final int Function(int day) valueForDay;
  final bool Function(int day) completedForDay;
  final VoidCallback onPrevMonth;
  final VoidCallback onNextMonth;
  final bool showDots;

  List<String> _buildWeekHeaders(Locale locale) {
    final refMonday = DateTime(2024, 1, 1);
    final fmt = DateFormat('E', locale.toString());
    return List.generate(7, (i) {
      final weekday = (weekStartDay - 1 + i) % 7 + 1;
      return fmt.format(refMonday.add(Duration(days: weekday - 1)));
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = EasyLocalization.of(context)?.locale ?? const Locale('en');
    final weekHeaders = _buildWeekHeaders(locale);
    final rows = ((leadingBlanks + daysInMonth) / 7).ceil();

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          CalendarMonthNav(
            displayMonth: displayMonth,
            habitColor: habitColor,
            onPrev: onPrevMonth,
            onNext: onNextMonth,
          ),
          const Gap(8),
          CalendarWeekHeader(headers: weekHeaders),
          const Gap(8),
          for (int row = 0; row < rows; row++)
            Row(
              children: List.generate(7, (col) {
                final day = row * 7 + col - leadingBlanks + 1;
                return CalendarGridCell(
                  day: day,
                  daysInMonth: daysInMonth,
                  leadingBlanks: leadingBlanks,
                  displayMonth: displayMonth,
                  habitColor: habitColor,
                  isToday: isToday,
                  isActiveDay: isActiveDay,
                  valueForDay: valueForDay,
                  completedForDay: completedForDay,
                  showDots: showDots,
                );
              }),
            ),
        ],
      ),
    );
  }
}
