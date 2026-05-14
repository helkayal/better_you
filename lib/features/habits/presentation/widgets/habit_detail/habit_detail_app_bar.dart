import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/habit.dart';
import '../../cubit/habits_cubit.dart';
import '../../views/add_habit_view.dart';
import 'delete_detail_button.dart';

class HabitDetailAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Habit habit;
  final HabitsCubit cubit;
  final double ts;

  const HabitDetailAppBar({
    super.key,
    required this.habit,
    required this.cubit,
    required this.ts,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        icon: Icon(Icons.arrow_back_ios_new_rounded, size: 24 * ts),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        DeleteDetailButton(habit: habit, cubit: cubit, ts: ts),
        IconButton(
          icon: Icon(
            Icons.edit_outlined,
            color: Theme.of(context).colorScheme.primary,
            size: 26 * ts,
          ),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: cubit,
                child: AddHabitView(habit: habit),
              ),
            ),
          ),
        ),
        SizedBox(width: 8 * ts),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
