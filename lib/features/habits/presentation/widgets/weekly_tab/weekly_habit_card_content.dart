import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/helpers/date_helper.dart';
import '../../../../settings/presentation/cubit/settings_cubit.dart';
import '../../../../settings/presentation/cubit/settings_state.dart';
import '../../../domain/entities/habit.dart';
import '../action_button.dart';
import '../habit_card_title.dart';
import 'weekly_day_circle.dart';

class WeeklyHabitCardContent extends StatelessWidget {
  final Habit habit;
  final TextTheme textTheme;
  final VoidCallback onAction;
  final VoidCallback onReset;

  const WeeklyHabitCardContent({
    super.key,
    required this.habit,
    required this.textTheme,
    required this.onAction,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    final settingsState = context.watch<SettingsCubit>().state;
    final weekStartDay = settingsState is SettingsLoaded
        ? settingsState.settings.weekStartDay
        : DateTime.saturday;

    final weekDays = DateHelper.currentWeekDays(weekStartDay: weekStartDay);
    final isTodayActive = habit.activeDays.contains(DateTime.now().weekday);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16,
      children: [
        Row(
          children: [
            Expanded(
              child: HabitCardTitle(habit: habit, textTheme: textTheme),
            ),
            ActionButton(
              habit: habit,
              onTap: onAction,
              onReset: onReset,
              isTodayActive: isTodayActive,
            ),
          ],
        ),

        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: weekDays.map((date) {
                final isActive = habit.activeDays.contains(date.weekday);

                final completed = habit.progress.any(
                  (p) => p.date == DateHelper.key(date) && p.completed,
                );

                return WeeklyDayCircle(
                  isActive: isActive,
                  isCompleted: completed,
                  colorValue: habit.colorValue,
                  label: DateHelper.dayLabel(date),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}
