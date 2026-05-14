import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/constants/habit_enums.dart';
import '../../domain/entities/habit.dart';
import 'habit_form_state.dart';

Habit buildHabitFromForm({
  required Habit? original,
  required HabitFormState form,
  required TextEditingController nameController,
  required TextEditingController descController,
}) {
  final trackType = HabitTrackType.values.byName(form.trackType);
  return Habit(
    id: original?.id ?? '',
    name: nameController.text.trim(),
    description: descController.text.trim(),
    icon: form.icon,
    colorValue: form.colorValue,
    order: original?.order ?? DateTime.now().millisecondsSinceEpoch,
    trackType: trackType,
    targetValue: trackType == HabitTrackType.time
        ? form.targetValue * 60
        : form.targetValue,
    targetUnit: form.targetUnit,
    repeatType: HabitRepeatType.values.byName(form.repeatType),
    activeDays: form.repeatType == HabitRepeatType.weekly.name
        ? List<int>.from(form.activeDays)
        : [1, 2, 3, 4, 5, 6, 7],
    monthlyDays: form.repeatType == HabitRepeatType.monthly.name
        ? form.monthlyDays
        : null,
    reminderEnabled: form.reminderEnabled,
    reminderTime: form.reminderEnabled ? form.reminderTime : null,
    progress: original?.progress ?? const [],
    createdAt: original?.createdAt ?? '',
  );
}

bool validateHabitForm({
  required BuildContext context,
  required GlobalKey<FormState> formKey,
  required HabitFormState form,
  required TextEditingController nameController,
  required void Function(String?) setNameError,
}) {
  if (!formKey.currentState!.validate()) {
    setNameError(
      nameController.text.trim().isEmpty
          ? AppStrings.validationNameRequired.tr()
          : null,
    );
    return false;
  }
  if (form.repeatType == HabitRepeatType.monthly.name &&
      (form.monthlyDays == null || form.monthlyDays!.isEmpty)) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppStrings.validationSelectDay.tr()),
        backgroundColor: Theme.of(context).colorScheme.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
    return false;
  }
  return true;
}
