import 'package:flutter/material.dart';
import '../../domain/entities/habit.dart';
import 'habit_card_actions.dart';

class HabitCard extends StatelessWidget {
  final Habit habit;
  final Widget child;
  final VoidCallback onDismissed;

  const HabitCard({
    super.key,
    required this.habit,
    required this.child,
    required this.onDismissed,
  });

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Dismissible(
        key: Key(habit.id),
        direction: DismissDirection.endToStart,
        onDismissed: (_) => onDismissed(),
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: theme.colorScheme.error,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(Icons.delete_outline, color: Colors.white, size: 28),
        ),
        child: GestureDetector(
          onTap: () => HabitCardActions.navigateToDetail(context, habit),
          child: Container(
            width: double.infinity,
            padding: EdgeInsetsDirectional.fromSTEB(
              16 * textScale,
              14 * textScale,
              16 * textScale,
              14 * textScale,
            ),
            decoration: BoxDecoration(
              color: Color(habit.colorValue).withValues(alpha: .25),
              borderRadius: BorderRadius.circular(20),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
