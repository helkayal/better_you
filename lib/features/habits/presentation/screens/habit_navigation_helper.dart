import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/habits_cubit.dart';
import '../cubit/habits_state.dart';
import 'habit_detail_screen.dart';

Future<void> openHabitFromNotification({
  required BuildContext context,
  required String habitId,
}) async {
  final cubit = context.read<HabitsCubit>();
  var state = cubit.state;
  if (state is! HabitsLoaded || state.habits.isEmpty) {
    await Future.delayed(const Duration(milliseconds: 300));
    state = cubit.state;
  }

  if (!context.mounted || state is! HabitsLoaded) return;
  if (state.habits.every((h) => h.id != habitId)) return;

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: HabitDetailScreen(habitId: habitId),
      ),
    ),
  );
}
