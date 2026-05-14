import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/habit.dart';
import '../cubit/habits_cubit.dart';
import '../cubit/timer_cubit.dart';
import '../cubit/timer_state.dart';
import '../widgets/timer_close_button.dart';
import '../widgets/timer_format_helper.dart';
import '../widgets/timer_habit_header.dart';
import '../widgets/timer_play_pause_button.dart';
import '../widgets/timer_ring.dart';

class HabitTimerScreen extends StatelessWidget {
  final Habit habit;
  const HabitTimerScreen({super.key, required this.habit});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          TimerCubit(habit: habit, habitsCubit: context.read<HabitsCubit>()),
      child: const _HabitTimerView(),
    );
  }
}

class _HabitTimerView extends StatelessWidget {
  const _HabitTimerView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimerCubit, TimerState>(
      builder: (context, state) {
        final cubit = context.read<TimerCubit>();
        final habit = cubit.habit;
        final color = Color(habit.colorValue);

        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          body: SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 5,
                children: [
                  TimerHabitHeader(
                    icon: habit.icon,
                    name: habit.name,
                    color: color,
                  ),
                  const SizedBox(height: 10),
                  TimerRing(
                    state: state,
                    color: color,
                    habit: habit,
                    formatTime: formatTimerDisplay,
                  ),
                  const SizedBox(height: 10),
                  if (state.remainingSeconds > 0)
                    TimerPlayPauseButton(
                      color: color,
                      state: state,
                      cubit: cubit,
                    ),
                  if (!state.isRunning) TimerCloseButton(cubit: cubit),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
