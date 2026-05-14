import 'package:flutter/material.dart';

import '../../../domain/entities/habit.dart';
import '../action_button.dart';
import '../habit_card_title.dart';

class TodayHabitCardContent extends StatelessWidget {
  final Habit habit;
  final TextTheme textTheme;
  final VoidCallback onAction;
  final VoidCallback onReset;

  const TodayHabitCardContent({
    super.key,
    required this.habit,
    required this.textTheme,
    required this.onAction,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: HabitCardTitle(habit: habit, textTheme: textTheme),
        ),

        ActionButton(onTap: onAction, onReset: onReset, habit: habit),
      ],
    );
  }
}
