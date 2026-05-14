import 'package:flutter/material.dart';

import '../../../domain/entities/habit.dart';
import '../../cubit/habits_cubit.dart';
import '../delete_habit_dialog.dart';

class DeleteDetailButton extends StatelessWidget {
  final Habit habit;
  final HabitsCubit cubit;
  final double ts;

  const DeleteDetailButton({
    super.key,
    required this.habit,
    required this.cubit,
    required this.ts,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        Icons.delete_outline,
        color: Theme.of(context).colorScheme.error,
        size: 26 * ts,
      ),
      onPressed: () => showDeleteHabitDialog(
        context: context,
        habit: habit,
        cubit: cubit,
        popCount: 2,
      ),
    );
  }
}
