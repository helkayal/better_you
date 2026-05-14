import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/helpers/date_helper.dart';
import '../../../../../core/helpers/habit_day_helper.dart';
import '../../../../settings/presentation/cubit/settings_cubit.dart';
import '../../../../settings/presentation/cubit/settings_state.dart';
import '../../../domain/entities/habit.dart';
import '../action_button.dart';
import '../habit_card_title.dart';
import 'month_day_cell.dart';

class MonthlyHabitCardContent extends StatelessWidget {
  final Habit habit;
  final VoidCallback onAction;
  final VoidCallback onReset;

  const MonthlyHabitCardContent({
    super.key,
    required this.habit,
    required this.onAction,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    final settingsState = context.watch<SettingsCubit>().state;
    final weekStartDay = settingsState is SettingsLoaded
        ? settingsState.settings.weekStartDay
        : DateTime.saturday;

    final TextTheme textTheme = Theme.of(context).textTheme;
    final days = DateHelper.daysInCurrentMonth();
    final leading = DateHelper.leadingEmptyDays(weekStartDay: weekStartDay);
    final isTodayActive =
        habit.monthlyDays?.contains(DateTime.now().day) == true;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 14,
      children: [
        Row(
          children: [
            Expanded(
              child: HabitCardTitle(habit: habit, textTheme: textTheme),
            ),
            ActionButton(
              onTap: onAction,
              onReset: onReset,
              habit: habit,
              isTodayActive: isTodayActive,
            ),
          ],
        ),

        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: GridView.count(
              padding: EdgeInsets.zero,
              crossAxisCount: 7,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
              childAspectRatio: 1.2,
              children: [
                ...List.generate(leading, (_) => const SizedBox()),
                ...days.map((date) {
                  final active = isHabitActiveOn(habit, date);
                  final completed = habit.progress.any(
                    (p) => p.date == DateHelper.key(date) && p.completed,
                  );

                  return MonthDayCell(
                    active: active,
                    completed: completed,
                    colorValue: habit.colorValue,
                  );
                }),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
