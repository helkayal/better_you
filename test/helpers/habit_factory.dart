import 'package:better_you/features/habits/domain/entities/habit.dart';
import 'package:better_you/core/constants/habit_enums.dart';
import 'package:better_you/core/helpers/date_helper.dart';

/// Returns a [Habit] pre-filled with sane defaults.
/// Override only the fields relevant to each test.
Habit makeHabit({
  String id = 'test-id',
  String name = 'Test Habit',
  HabitTrackType trackType = HabitTrackType.task,
  HabitRepeatType repeatType = HabitRepeatType.daily,
  int targetValue = 1,
  List<int> activeDays = const [1, 2, 3, 4, 5, 6, 7],
  List<int>? monthlyDays,
  List<HabitProgress> progress = const [],
}) {
  return Habit(
    id: id,
    name: name,
    description: '',
    colorValue: 0xFF5B67CA,
    icon: '✅',
    order: 0,
    trackType: trackType,
    targetValue: targetValue,
    targetUnit: 'times',
    repeatType: repeatType,
    activeDays: activeDays,
    monthlyDays: monthlyDays,
    reminderEnabled: false,
    progress: progress,
    createdAt: DateTime.now().toIso8601String(),
  );
}

/// Creates a [HabitProgress] marking [date] as completed (value == targetValue).
HabitProgress completedOn(DateTime date, {int value = 1}) => HabitProgress(
      date: DateHelper.key(date),
      value: value,
      completed: true,
    );

/// Creates a [HabitProgress] for [date] with a partial value (not completed).
HabitProgress partialOn(DateTime date, {int value = 0}) => HabitProgress(
      date: DateHelper.key(date),
      value: value,
      completed: false,
    );
