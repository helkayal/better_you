import 'package:flutter/material.dart';
import '../../../domain/entities/habit.dart';
import '../habit_card.dart';
import 'monthly_habit_card_content.dart';

class MonthlyHabitCard extends StatelessWidget {
  final Habit habit;
  final VoidCallback onAction;
  final VoidCallback onReset;
  final VoidCallback onDismissed;

  const MonthlyHabitCard({
    super.key,
    required this.habit,
    required this.onAction,
    required this.onReset,
    required this.onDismissed,
  });

  @override
  Widget build(BuildContext context) {
    return HabitCard(
      habit: habit,
      onDismissed: onDismissed,
      child: MonthlyHabitCardContent(
        habit: habit,
        onAction: onAction,
        onReset: onReset,
      ),
    );
  }
}
