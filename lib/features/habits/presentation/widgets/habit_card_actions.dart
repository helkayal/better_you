import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_dialog.dart';
import '../../domain/entities/habit.dart';
import '../cubit/habits_cubit.dart';
import '../screens/habit_detail_screen.dart';
import '../screens/habit_timer_screen.dart';
import '../views/add_habit_view.dart';
import 'habit_options_sheet.dart';

extension HabitNavigation on BuildContext {
  void navigateToHabitDetail(Habit habit) {
    final cubit = read<HabitsCubit>();
    Navigator.push(
      this,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: HabitDetailScreen(habitId: habit.id),
        ),
      ),
    );
  }

  void navigateToHabitTimer(Habit habit) {
    final cubit = read<HabitsCubit>();
    Navigator.push(
      this,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: HabitTimerScreen(habit: habit),
        ),
      ),
    );
  }

  void navigateToEditHabit(Habit habit) {
    final cubit = read<HabitsCubit>();
    Navigator.push(
      this,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: AddHabitView(habit: habit),
        ),
      ),
    );
  }
}

class HabitCardActions {
  static void navigateToDetail(BuildContext context, Habit habit) =>
      context.navigateToHabitDetail(habit);
  static void navigateToTimer(BuildContext context, Habit habit) =>
      context.navigateToHabitTimer(habit);
  static void navigateToEdit(BuildContext context, Habit habit) =>
      context.navigateToEditHabit(habit);

  static void showOptionsSheet(BuildContext context, Habit habit) {
    final cubit = context.read<HabitsCubit>();
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) =>
          HabitOptionsSheet(habit: habit, cubit: cubit, parentContext: context),
    );
  }

  static void confirmDelete(
    BuildContext context,
    Habit habit,
    HabitsCubit cubit,
  ) {
    AppDialog.show(
      context,
      title: AppStrings.deleteHabitTitle.tr(),
      body: AppStrings.deleteHabitContent.tr(namedArgs: {'name': habit.name}),
      confirmText: AppStrings.delete.tr(),
      confirmColor: Theme.of(context).colorScheme.error,
      onConfirm: () => cubit.removeHabit(habit.id),
    );
  }
}
