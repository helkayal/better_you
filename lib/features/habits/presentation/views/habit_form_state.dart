import 'dart:math';

import '../../../../../config/habit_colors.dart';
import '../../../../../config/habit_icons.dart';
import '../../domain/entities/habit.dart';
import '../../../../../core/constants/habit_enums.dart';

class HabitFormState {
  String trackType;
  String repeatType;
  int targetValue;
  String targetUnit;
  late int colorValue;
  late String icon;
  bool reminderEnabled;
  String reminderTime;
  List<int> activeDays;
  List<int>? monthlyDays;

  HabitFormState.fromNew()
    : trackType = HabitTrackType.task.name,
      repeatType = HabitRepeatType.daily.name,
      targetValue = 1,
      targetUnit = '',
      reminderEnabled = false,
      reminderTime = '09:00',
      activeDays = [1, 2, 3, 4, 5, 6, 7] {
    icon = HabitIcons.allIcons[Random().nextInt(HabitIcons.allIcons.length)];
    colorValue = HabitColors.colors[Random().nextInt(HabitColors.colors.length)]
        .toARGB32();
  }

  HabitFormState.fromHabit(Habit h)
    : trackType = h.trackType.name,
      repeatType = h.repeatType.name,
      targetValue = h.trackType == HabitTrackType.time
          ? h.targetValue ~/ 60
          : h.targetValue,
      targetUnit = h.targetUnit,

      colorValue = h.colorValue,
      icon = h.icon,
      reminderEnabled = h.reminderEnabled,
      reminderTime = h.reminderTime ?? '09:00',
      activeDays = List<int>.from(h.activeDays),
      monthlyDays = h.monthlyDays != null
          ? List<int>.from(h.monthlyDays!)
          : null;
}
