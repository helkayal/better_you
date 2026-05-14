import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/habit_enums.dart';
import '../../domain/entities/habit.dart';
import '../../domain/usecases/calculate_habit_progress.dart';
import '../../../settings/presentation/cubit/settings_cubit.dart';
import '../../../settings/presentation/cubit/settings_state.dart';
import 'action_button_label.dart';

class ActionButton extends StatelessWidget {
  const ActionButton({
    super.key,
    required this.onTap,
    required this.onReset,
    required this.habit,
    this.isTodayActive = true,
  });

  final VoidCallback onTap;
  final VoidCallback onReset;
  final Habit habit;
  final bool isTodayActive;

  IconData _resolveIcon(bool isCompleted) {
    if (isCompleted) return Icons.check_circle;
    switch (habit.trackType) {
      case HabitTrackType.task:
        return Icons.check;
      case HabitTrackType.time:
        return Icons.play_arrow;
      case HabitTrackType.amount:
        return Icons.add;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!isTodayActive) return const SizedBox.shrink();

    final today = CalculateHabitProgress().today(habit);
    final isCompleted = today.completed;
    final color = Color(habit.colorValue);
    final settingsState = context.watch<SettingsCubit>().state;
    final soundsEnabled = settingsState is SettingsLoaded
        ? settingsState.settings.sounds
        : true;
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    final icon = _resolveIcon(isCompleted);

    return SizedBox(
      width: 85 * textScale,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 4,
        children: [
          InkWell(
            onTap: () {
              if (soundsEnabled) HapticFeedback.lightImpact();
              if (isCompleted) {
                onReset();
              } else {
                onTap();
              }
            },
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: 30 * textScale,
              height: 30 * textScale,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted ? color.withValues(alpha: .15) : null,
                border: Border.all(color: color, width: 2),
              ),
              child: Icon(
                icon,
                size: 24 * textScale,
                color: color.withValues(alpha: isCompleted ? 1.0 : .75),
              ),
            ),
          ),
          ActionButtonLabel(habit: habit, today: today),
        ],
      ),
    );
  }
}
