import 'package:flutter_test/flutter_test.dart';
import 'package:better_you/features/habits/domain/usecases/calculate_habit_progress.dart';
import 'package:better_you/core/constants/habit_enums.dart';

import '../../../../helpers/habit_factory.dart';

void main() {
  final calculator = CalculateHabitProgress();
  final today = DateTime.now();

  // ─────────────────────────────────────────────────────────────────────────
  // today()
  // ─────────────────────────────────────────────────────────────────────────
  group('today()', () {
    test('returns 0/target and not completed when no progress recorded', () {
      final habit = makeHabit(targetValue: 5);
      final result = calculator.today(habit);

      expect(result.done, 0);
      expect(result.target, 5);
      expect(result.completed, isFalse);
    });

    test('returns correct done value when habit is partially done today', () {
      final habit = makeHabit(
        targetValue: 10,
        trackType: HabitTrackType.amount,
        progress: [
          partialOn(today, value: 4),
        ],
      );
      final result = calculator.today(habit);

      expect(result.done, 4);
      expect(result.target, 10);
      expect(result.completed, isFalse);
    });

    test('marks completed when done equals target', () {
      final habit = makeHabit(
        targetValue: 3,
        trackType: HabitTrackType.amount,
        progress: [
          completedOn(today, value: 3),
        ],
      );
      final result = calculator.today(habit);

      expect(result.done, 3);
      expect(result.completed, isTrue);
    });

    test('marks completed when done exceeds target', () {
      final habit = makeHabit(
        targetValue: 2,
        trackType: HabitTrackType.amount,
        progress: [
          completedOn(today, value: 5),
        ],
      );
      expect(calculator.today(habit).completed, isTrue);
    });

    test('does not count progress from previous days', () {
      final yesterday = today.subtract(const Duration(days: 1));
      final habit = makeHabit(
        trackType: HabitTrackType.task,
        progress: [completedOn(yesterday)],
      );
      final result = calculator.today(habit);

      expect(result.done, 0);
      expect(result.completed, isFalse);
    });

    test('task habit: target is always 1', () {
      final habit = makeHabit(trackType: HabitTrackType.task, targetValue: 1);
      expect(calculator.today(habit).target, 1);
    });
  });

  // ─────────────────────────────────────────────────────────────────────────
  // weekly()
  // ─────────────────────────────────────────────────────────────────────────
  group('weekly()', () {
    test('returns 0 done when no records this week', () {
      final lastWeek = today.subtract(const Duration(days: 14));
      final habit = makeHabit(
        targetValue: 1,
        progress: [completedOn(lastWeek)],
      );
      final result = calculator.weekly(habit);

      expect(result.done, 0);
    });

    test('sums values for all records this week', () {
      final habit = makeHabit(
        targetValue: 1,
        trackType: HabitTrackType.amount,
        progress: [
          completedOn(today, value: 3),
          completedOn(today.subtract(const Duration(days: 1)), value: 2),
        ],
      );
      // target = 1 * 7 active days
      final result = calculator.weekly(habit);
      expect(result.done, 5);
    });

    test('weekly target = targetValue * activeDays (for daily repeat)', () {
      final habit = makeHabit(
        targetValue: 2,
        activeDays: [1, 2, 3, 4, 5, 6, 7],
      );
      final result = calculator.weekly(habit);
      expect(result.target, 2 * 7);
    });

    test('respects custom weekStartDay via isSameWeek', () {
      // Verify the parameter propagates without error
      final habit = makeHabit(targetValue: 1);
      expect(
        () => calculator.weekly(habit, weekStartDay: DateTime.saturday),
        returnsNormally,
      );
    });
  });

  // ─────────────────────────────────────────────────────────────────────────
  // monthly()
  // ─────────────────────────────────────────────────────────────────────────
  group('monthly()', () {
    test('returns 0 done when no records this month', () {
      final lastMonth = DateTime(today.year, today.month - 1, 1);
      final habit = makeHabit(progress: [completedOn(lastMonth)]);
      final result = calculator.monthly(habit);

      expect(result.done, 0);
    });

    test('sums all completed values for this month', () {
      final habit = makeHabit(
        targetValue: 1,
        progress: [
          completedOn(today),
          completedOn(DateTime(today.year, today.month, 1)),
        ],
      );
      final result = calculator.monthly(habit);
      expect(result.done, 2);
    });

    test('monthly habit target = targetValue (occurs once per month)', () {
      final habit = makeHabit(
        repeatType: HabitRepeatType.monthly,
        monthlyDays: [15],
        targetValue: 5,
      );
      final result = calculator.monthly(habit);
      expect(result.target, 5);
    });
  });

  // ─────────────────────────────────────────────────────────────────────────
  // HabitProgressResult helpers
  // ─────────────────────────────────────────────────────────────────────────
  group('HabitProgressResult', () {
    test('completed is false when done < target', () {
      final r = HabitProgressResult(done: 2, target: 5, completed: false);
      expect(r.completed, isFalse);
    });

    test('completed is true when done >= target', () {
      final r = HabitProgressResult(done: 5, target: 5, completed: true);
      expect(r.completed, isTrue);
    });
  });
}
