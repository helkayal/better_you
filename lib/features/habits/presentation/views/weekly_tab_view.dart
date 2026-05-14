import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/habit_enums.dart';
import '../../../../core/widgets/app_loading.dart';
import '../cubit/habits_cubit.dart';
import '../cubit/habits_state.dart';
import '../widgets/habit_list_view.dart';
import '../widgets/habits_empty_state.dart';

class WeeklyTabView extends StatelessWidget {
  const WeeklyTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HabitsCubit, HabitsState>(
      builder: (context, state) {
        if (state is HabitsLoading) return const AppLoading();

        if (state is HabitsLoaded) {
          final habits = state.habits
              .where((h) => h.repeatType == HabitRepeatType.weekly)
              .toList();

          if (habits.isEmpty) return const HabitsEmptyState();
          return HabitListView(habits: habits);
        }

        return const SizedBox.shrink();
      },
    );
  }
}
