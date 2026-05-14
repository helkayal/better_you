import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../../../core/helpers/date_helper.dart';
import '../../domain/entities/habit.dart';
import '../cubit/habits_cubit.dart';
import 'habit_card_actions.dart';

class HabitOptionsSheet extends StatelessWidget {
  final Habit habit;
  final HabitsCubit cubit;
  final BuildContext parentContext;

  const HabitOptionsSheet({
    super.key,
    required this.habit,
    required this.cubit,
    required this.parentContext,
  });

  bool get _isCompletedToday {
    final today = DateHelper.todayKey();
    return habit.progress.any((p) => p.date == today && p.completed);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: theme.dividerColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              habit.name,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 8),
          if (!_isCompletedToday)
            ListTile(
              leading: Icon(
                Icons.edit_outlined,
                color: theme.colorScheme.primary,
              ),
              title: Text(AppStrings.habitsEdit.tr()),
              onTap: () {
                Navigator.pop(context);
                HabitCardActions.navigateToEdit(parentContext, habit);
              },
            ),
          ListTile(
            leading: Icon(Icons.replay, color: theme.colorScheme.tertiary),
            title: Text(AppStrings.habitsResetToday.tr()),
            onTap: () {
              Navigator.pop(context);
              cubit.resetHabit(habit);
            },
          ),
          ListTile(
            leading: Icon(Icons.delete_outline, color: theme.colorScheme.error),
            title: Text(
              AppStrings.habitsDelete.tr(),
              style: TextStyle(color: theme.colorScheme.error),
            ),
            onTap: () {
              Navigator.pop(context);
              HabitCardActions.confirmDelete(parentContext, habit, cubit);
            },
          ),
        ],
      ),
    );
  }
}
