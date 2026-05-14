import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/constants/habit_enums.dart';
import '../../domain/entities/habit.dart';
import '../../domain/usecases/calculate_habit_progress.dart';

class ActionButtonLabel extends StatelessWidget {
  final Habit habit;
  final HabitProgressResult today;

  const ActionButtonLabel({
    super.key,
    required this.habit,
    required this.today,
  });

  String _formatTime(int doneSeconds, int targetSeconds) {
    final useHours = targetSeconds >= 3600;
    String f(int s) {
      final h = s ~/ 3600;
      final m = (s % 3600) ~/ 60;
      final sec = s % 60;
      return useHours
          ? '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}'
          : '${m.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
    }

    return '${f(doneSeconds)} / ${f(targetSeconds)}';
  }

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.displaySmall;
    if (habit.trackType == HabitTrackType.time) {
      return Text(
        _formatTime(today.done, today.target),
        style: style,
        textAlign: TextAlign.center,
      );
    }
    if (habit.trackType == HabitTrackType.amount) {
      return Text(
        '${today.done} / ${today.target} ${habit.targetUnit}',
        style: style,
        textAlign: TextAlign.center,
      );
    }
    if (today.completed) {
      return Text(
        AppStrings.actionDone.tr(),
        style: style,
        textAlign: TextAlign.center,
      );
    }
    return const SizedBox.shrink();
  }
}
