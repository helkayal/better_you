import 'package:flutter/material.dart';

import '../../../domain/entities/habit.dart';
import '../habit_card.dart';
import 'daily_habit_card_content.dart';

class DailyHabitCard extends StatelessWidget {
  final Habit habit;
  final VoidCallback onAction;
  final VoidCallback onReset;
  final VoidCallback onDismissed;

  const DailyHabitCard({
    super.key,
    required this.habit,
    required this.onAction,
    required this.onReset,
    required this.onDismissed,
  });

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return HabitCard(
      habit: habit,
      onDismissed: onDismissed,
      child: TodayHabitCardContent(
        habit: habit,
        textTheme: textTheme,
        onAction: onAction,
        onReset: onReset,
      ),
    );
  }
}
