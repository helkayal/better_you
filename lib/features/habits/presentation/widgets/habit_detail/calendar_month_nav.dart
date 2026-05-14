import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CalendarMonthNav extends StatelessWidget {
  final DateTime displayMonth;
  final Color habitColor;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  const CalendarMonthNav({
    super.key,
    required this.displayMonth,
    required this.habitColor,
    required this.onPrev,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: Icon(Icons.chevron_left, color: habitColor),
          onPressed: onPrev,
        ),
        Text(
          DateFormat('MMMM yyyy').format(displayMonth),
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        IconButton(
          icon: Icon(Icons.chevron_right, color: habitColor),
          onPressed: onNext,
        ),
      ],
    );
  }
}
