import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/widgets/app_dialog.dart';
import '../../domain/entities/habit.dart';
import '../cubit/habits_cubit.dart';

void showDeleteHabitDialog({
  required BuildContext context,
  required Habit habit,
  required HabitsCubit cubit,
  int popCount = 1,
}) {
  AppDialog.show(
    context,
    title: AppStrings.deleteHabitTitle.tr(),
    body: AppStrings.deleteHabitContent.tr(namedArgs: {'name': habit.name}),
    confirmText: AppStrings.delete.tr(),
    confirmColor: Theme.of(context).colorScheme.error,
    onConfirm: () {
      if (popCount > 1) Navigator.pop(context);
      cubit.removeHabit(habit.id);
    },
  );
}
