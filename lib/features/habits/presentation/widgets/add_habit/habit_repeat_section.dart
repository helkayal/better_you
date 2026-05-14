import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/constants/habit_enums.dart';
import 'section_label.dart';
import 'segmented_selector.dart';
import 'weekly_days_picker.dart';
import 'monthly_days_picker.dart';

class HabitRepeatSection extends StatelessWidget {
  final String repeatType;
  final List<int> activeDays;
  final List<int>? monthlyDays;
  final ValueChanged<String> onRepeatTypeChanged;
  final ValueChanged<List<int>> onActiveDaysChanged;
  final ValueChanged<List<int>?> onMonthlyDaysChanged;

  const HabitRepeatSection({
    super.key,
    required this.repeatType,
    required this.activeDays,
    required this.monthlyDays,
    required this.onRepeatTypeChanged,
    required this.onActiveDaysChanged,
    required this.onMonthlyDaysChanged,
  });

  String _repeatLabel(String key) {
    switch (key) {
      case 'daily':
        return AppStrings.repeatDaily.tr().toLowerCase();
      case 'weekly':
        return AppStrings.repeatWeekly.tr().toLowerCase();
      case 'monthly':
        return AppStrings.repeatMonthly.tr().toLowerCase();
      default:
        return key;
    }
  }

  String _repeatKey(String label) {
    if (label == AppStrings.repeatWeekly.tr().toLowerCase()) {
      return HabitRepeatType.weekly.name;
    }
    if (label == AppStrings.repeatMonthly.tr().toLowerCase()) {
      return HabitRepeatType.monthly.name;
    }
    return HabitRepeatType.daily.name;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(context: context, text: AppStrings.habitRepeat.tr()),
        SegmentedSelector(
          key: const ValueKey('repeat_selector'),
          values: [
            AppStrings.repeatDaily.tr(),
            AppStrings.repeatWeekly.tr(),
            AppStrings.repeatMonthly.tr(),
          ],
          selected: _repeatLabel(repeatType),
          onChanged: (v) {
            final newKey = _repeatKey(v);
            if (newKey == repeatType) return;

            onRepeatTypeChanged(newKey);
            if (newKey == HabitRepeatType.weekly.name) {
              onActiveDaysChanged([]);
            } else {
              onActiveDaysChanged([1, 2, 3, 4, 5, 6, 7]);
            }

            if (newKey != HabitRepeatType.monthly.name) {
              onMonthlyDaysChanged(null);
            }
          },
        ),
        if (repeatType == HabitRepeatType.weekly.name)
          WeeklyDaysPicker(
            selectedDays: activeDays,
            onChanged: (days) => onActiveDaysChanged(List<int>.from(days)),
          ),
        if (repeatType == HabitRepeatType.monthly.name)
          MonthlyDaysPicker(
            selectedDays: monthlyDays,
            onChanged: onMonthlyDaysChanged,
          ),
      ],
    );
  }
}
