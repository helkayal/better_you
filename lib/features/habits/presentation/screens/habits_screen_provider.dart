import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/di.dart';
import '../cubit/habits_cubit.dart';
import 'habits_screen.dart';

class HabitsScreenProvider extends StatelessWidget {
  const HabitsScreenProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<HabitsCubit>()..loadHabits(),
      child: const HabitsScreen(),
    );
  }
}
