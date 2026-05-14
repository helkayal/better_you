import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/app_loading.dart';
import '../cubit/habits_cubit.dart';
import '../cubit/habits_state.dart';
import '../widgets/habit_list_view.dart';
import '../widgets/habits_empty_state.dart';

class AllTabView extends StatelessWidget {
  const AllTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HabitsCubit, HabitsState>(
      builder: (context, state) {
        if (state is HabitsLoading) return const AppLoading();

        if (state is HabitsLoaded) {
          if (state.habits.isEmpty) return const HabitsEmptyState();
          return HabitListView(habits: state.habits);
        }

        return const SizedBox();
      },
    );
  }
}
