import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/habits_cubit.dart';
import '../cubit/habits_state.dart';
import '../widgets/habit_detail/habit_detail_body.dart';

class HabitDetailScreen extends StatefulWidget {
  const HabitDetailScreen({super.key, required this.habitId});
  final String habitId;

  @override
  State<HabitDetailScreen> createState() => _HabitDetailScreenState();
}

class _HabitDetailScreenState extends State<HabitDetailScreen> {
  late DateTime _displayMonth;

  @override
  void initState() {
    super.initState();
    _displayMonth = DateTime(DateTime.now().year, DateTime.now().month);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HabitsCubit, HabitsState>(
      builder: (context, state) {
        if (state is! HabitsLoaded) return const SizedBox();

        final habit = state.habits
            .where((h) => h.id == widget.habitId)
            .firstOrNull;
        if (habit == null) {
          WidgetsBinding.instance.addPostFrameCallback(
            (_) => Navigator.pop(context),
          );
          return const SizedBox();
        }

        return HabitDetailBody(
          habit: habit,
          displayMonth: _displayMonth,
          onPrevMonth: () => setState(
            () => _displayMonth = DateTime(
              _displayMonth.year,
              _displayMonth.month - 1,
            ),
          ),
          onNextMonth: () => setState(
            () => _displayMonth = DateTime(
              _displayMonth.year,
              _displayMonth.month + 1,
            ),
          ),
        );
      },
    );
  }
}
