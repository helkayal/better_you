import 'package:flutter_test/flutter_test.dart';
import 'package:better_you/features/habits/domain/usecases/calculate_habit_streak.dart';
import 'package:better_you/features/habits/domain/usecases/streak_result.dart';
import 'package:better_you/core/constants/habit_enums.dart';

import '../../../../helpers/habit_factory.dart';

void main() {
  final calculator = CalculateHabitStreak();
  final today = DateTime.now();

  // ─────────────────────────────────────────────────────────────────────────
  // Empty progress
  // ─────────────────────────────────────────────────────────────────────────
  group('empty progress', () {
    test('returns current=0 longest=0 aboutToBreak=false', () {
      final habit = makeHabit();
      final result = calculator.call(habit);

      expect(result.current, 0);
      expect(result.longest, 0);
      expect(result.aboutToBreak, isFalse);
    });
  });

  // ─────────────────────────────────────────────────────────────────────────
  // current streak
  // ─────────────────────────────────────────────────────────────────────────
  group('current streak', () {
    test('counts consecutive completed days up to today', () {
      final habit = makeHabit(
        progress: [
          completedOn(today),
          completedOn(today.subtract(const Duration(days: 1))),
          completedOn(today.subtract(const Duration(days: 2))),
        ],
      );
      expect(calculator.call(habit).current, 3);
    });

    test('streak breaks on a missed day', () {
      final habit = makeHabit(
        progress: [
          completedOn(today),
          // gap: yesterday is missing
          completedOn(today.subtract(const Duration(days: 2))),
        ],
      );
      expect(calculator.call(habit).current, 1);
    });

    test('streak is 0 when today is not completed', () {
      final habit = makeHabit(
        progress: [
          completedOn(today.subtract(const Duration(days: 1))),
          completedOn(today.subtract(const Duration(days: 2))),
        ],
      );
      expect(calculator.call(habit).current, 0);
    });

    test('partial progress (not completed) does not count', () {
      final habit = makeHabit(
        targetValue: 5,
        progress: [
          partialOn(today, value: 3),
        ],
      );
      expect(calculator.call(habit).current, 0);
    });

    test('weekly habit: skips non-active days in streak count', () {
      // Active only on Monday (1) & Wednesday (3)
      final habit = makeHabit(
        repeatType: HabitRepeatType.weekly,
        activeDays: [DateTime.monday, DateTime.wednesday],
        progress: [
          completedOn(today),
        ],
      );
      // Should not throw, streak calculation completes
      expect(() => calculator.call(habit), returnsNormally);
    });

    test('monthly habit: only the monthlyDay counts as a valid habit day', () {
      final habit = makeHabit(
        repeatType: HabitRepeatType.monthly,
        monthlyDays: [today.day],
        progress: [completedOn(today)],
      );
      expect(calculator.call(habit).current, greaterThanOrEqualTo(1));
    });
  });

  // ─────────────────────────────────────────────────────────────────────────
  // longest streak
  // ─────────────────────────────────────────────────────────────────────────
  group('longest streak', () {
    test('returns longest historical streak', () {
      // 3-day streak followed by a gap, then a 1-day streak today
      final habit = makeHabit(
        progress: [
          completedOn(today),
          // gap
          completedOn(today.subtract(const Duration(days: 5))),
          completedOn(today.subtract(const Duration(days: 6))),
          completedOn(today.subtract(const Duration(days: 7))),
        ],
      );
      expect(calculator.call(habit).longest, 3);
    });

    test('single completed day gives longest=1', () {
      final habit = makeHabit(progress: [completedOn(today)]);
      expect(calculator.call(habit).longest, 1);
    });

    test('longest is at least as long as current', () {
      final habit = makeHabit(
        progress: [
          completedOn(today),
          completedOn(today.subtract(const Duration(days: 1))),
        ],
      );
      final result = calculator.call(habit);
      expect(result.longest, greaterThanOrEqualTo(result.current));
    });
  });

  // ─────────────────────────────────────────────────────────────────────────
  // aboutToBreak
  // ─────────────────────────────────────────────────────────────────────────
  group('aboutToBreak', () {
    test('is true when today is a valid habit day and not yet completed', () {
      final habit = makeHabit(
        progress: [
          completedOn(today.subtract(const Duration(days: 1))),
        ],
      );
      // Today is daily, not completed → streak is about to break
      expect(calculator.call(habit).aboutToBreak, isTrue);
    });

    test('is false when today is already completed', () {
      final habit = makeHabit(progress: [completedOn(today)]);
      expect(calculator.call(habit).aboutToBreak, isFalse);
    });

    test('is false when today is not a valid habit day (weekly, not active today)', () {
      // Active only on a different weekday
      final tomorrow = today.add(const Duration(days: 1));
      final habit = makeHabit(
        repeatType: HabitRepeatType.weekly,
        activeDays: [tomorrow.weekday], // only tomorrow is active
      );
      expect(calculator.call(habit).aboutToBreak, isFalse);
    });
  });

  // ─────────────────────────────────────────────────────────────────────────
  // StreakResult fields
  // ─────────────────────────────────────────────────────────────────────────
  group('StreakResult', () {
    test('all fields are accessible', () {
      const result = StreakResult(current: 5, longest: 10, aboutToBreak: false);
      expect(result.current, 5);
      expect(result.longest, 10);
      expect(result.aboutToBreak, isFalse);
    });
  });
}
