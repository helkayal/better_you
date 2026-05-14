import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/constants/habit_enums.dart';
import '../../../domain/entities/habit.dart';

class HabitDetailHeader extends StatelessWidget {
  final Habit habit;
  final Color color;

  const HabitDetailHeader({
    super.key,
    required this.habit,
    required this.color,
  });

  String get _repeatLabel {
    switch (habit.repeatType) {
      case HabitRepeatType.daily:
        return AppStrings.repeatDaily.tr();
      case HabitRepeatType.weekly:
        return AppStrings.repeatWeekly.tr();
      case HabitRepeatType.monthly:
        return AppStrings.repeatMonthly.tr();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textScale = MediaQuery.textScalerOf(context).scale(1);

    return Column(
      children: [
        Container(
          width: 72 * textScale,
          height: 72 * textScale,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: 0.15),
          ),
          child: Center(
            child: Text(habit.icon, style: TextStyle(fontSize: 34 * textScale)),
          ),
        ),
        const Gap(12),
        Text(
          habit.name,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        if (habit.description.isNotEmpty) ...[
          const Gap(4),
          Text(
            habit.description,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
            textAlign: TextAlign.center,
          ),
        ],
        const Gap(20),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.repeat_rounded,
              size: 18 * textScale,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
            const Gap(6),
            Text(
              _repeatLabel,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
