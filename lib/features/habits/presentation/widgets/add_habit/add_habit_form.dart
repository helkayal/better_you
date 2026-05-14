import 'package:better_you/config/app_config.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../config/habit_colors.dart';
import 'color_picker.dart';
import 'habit_reminder_section.dart';
import 'habit_repeat_section.dart';
import 'habit_track_section.dart';
import 'icon_picker_dialog.dart';
import 'icon_preview.dart';
import 'text_fields.dart';

class AddHabitForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final int colorValue;
  final String icon;
  final String trackType;
  final int targetValue;
  final String targetUnit;
  final String repeatType;
  final List<int> activeDays;
  final List<int>? monthlyDays;
  final bool reminderEnabled;
  final String reminderTime;
  final String? nameError;
  final TextEditingController nameController;
  final TextEditingController descController;
  final ValueChanged<String> onIconSelected;
  final ValueChanged<int> onColorSelected;
  final ValueChanged<String> onTrackTypeChanged;
  final ValueChanged<int> onTargetValueChanged;
  final ValueChanged<String> onTargetUnitChanged;
  final ValueChanged<String> onRepeatTypeChanged;
  final ValueChanged<List<int>> onActiveDaysChanged;
  final ValueChanged<List<int>?> onMonthlyDaysChanged;
  final ValueChanged<bool> onReminderEnabledChanged;
  final ValueChanged<String> onReminderTimeChanged;

  const AddHabitForm({
    super.key,
    required this.formKey,
    required this.colorValue,
    required this.icon,
    required this.trackType,
    required this.targetValue,
    required this.targetUnit,
    required this.repeatType,
    required this.activeDays,
    required this.monthlyDays,
    required this.reminderEnabled,
    required this.reminderTime,
    required this.nameController,
    required this.descController,
    this.nameError,
    required this.onIconSelected,
    required this.onColorSelected,
    required this.onTrackTypeChanged,
    required this.onTargetValueChanged,
    required this.onTargetUnitChanged,
    required this.onRepeatTypeChanged,
    required this.onActiveDaysChanged,
    required this.onMonthlyDaysChanged,
    required this.onReminderEnabledChanged,
    required this.onReminderTimeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          IconPreview(
            colorValue: colorValue,
            icon: icon,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                fullscreenDialog: true,
                builder: (_) => HabitIconPickerDialog(
                  selectedIcon: icon,
                  onIconSelected: onIconSelected,
                ),
              ),
            ),
          ),
          const Gap(12),
          HabitTextFields(
            nameController: nameController,
            descController: descController,
            nameError: nameError,
          ),
          const Gap(16),
          HabitColorPicker(
            colors: HabitColors.colors,
            selectedColorValue: colorValue,
            onColorSelected: (c) => onColorSelected(c.toARGB32()),
          ),
          const Gap(24),
          HabitTrackSection(
            trackType: trackType,
            targetValue: targetValue,
            targetUnit: targetUnit,
            onTrackTypeChanged: onTrackTypeChanged,
            onTargetValueChanged: onTargetValueChanged,
            onTargetUnitChanged: onTargetUnitChanged,
          ),
          const Gap(24),
          HabitRepeatSection(
            repeatType: repeatType,
            activeDays: activeDays,
            monthlyDays: monthlyDays,
            onRepeatTypeChanged: onRepeatTypeChanged,
            onActiveDaysChanged: onActiveDaysChanged,
            onMonthlyDaysChanged: onMonthlyDaysChanged,
          ),
          if (AppConfig.enableReminders) ...[
            const Gap(32),
            HabitReminderSection(
              enabled: reminderEnabled,
              time: reminderTime,
              onEnabledChanged: onReminderEnabledChanged,
              onTimeChanged: onReminderTimeChanged,
            ),
          ],
        ],
      ),
    );
  }
}
