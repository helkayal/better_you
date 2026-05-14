import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../domain/entities/habit.dart';
import '../../domain/usecases/calculate_habit_streak.dart';
import '../../../settings/presentation/cubit/settings_cubit.dart';
import '../../../settings/presentation/cubit/settings_state.dart';

class HabitCardTitle extends StatelessWidget {
  final Habit habit;
  final TextTheme textTheme;

  const HabitCardTitle({
    super.key,
    required this.habit,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    final settingsState = context.watch<SettingsCubit>().state;
    final showStreak = settingsState is SettingsLoaded
        ? settingsState.settings.showStreak
        : true;

    final streak = showStreak ? CalculateHabitStreak()(habit) : null;
    final textScale = MediaQuery.textScalerOf(context).scale(1);

    return Row(
      spacing: 12,
      children: [
        Container(
          width: 42 * textScale,
          height: 42 * textScale,
          decoration: BoxDecoration(
            color: Color(habit.colorValue).withValues(alpha: .25),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(habit.icon, style: textTheme.headlineLarge),
          ),
        ),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text(habit.name, style: textTheme.displayLarge),
              if (showStreak && streak != null)
                Row(
                  spacing: 4,
                  children: [
                    Text('🔥', style: textTheme.displayMedium),
                    Text(
                      '${streak.current} ${AppStrings.streakDays.tr()}',
                      style: textTheme.displayMedium,
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}
