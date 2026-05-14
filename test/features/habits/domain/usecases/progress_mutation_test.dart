import 'package:flutter_test/flutter_test.dart';
import 'package:better_you/features/habits/domain/usecases/update_today_progress.dart';
import 'package:better_you/features/habits/domain/usecases/reset_today_progress.dart';
import 'package:better_you/core/helpers/date_helper.dart';

import '../../../../helpers/habit_factory.dart';

void main() {
  final today = DateTime.now();
  final todayKey = DateHelper.key(today);
  final yesterday = today.subtract(const Duration(days: 1));

  // ─────────────────────────────────────────────────────────────────────────
  // updateTodayProgress()
  // ─────────────────────────────────────────────────────────────────────────
  group('updateTodayProgress()', () {
    test('creates a new progress record when none exists for today', () {
      final habit = makeHabit(targetValue: 3);
      final updated = updateTodayProgress(habit: habit, addValue: 1);

      final todayRecord =
          updated.progress.where((p) => p.date == todayKey).toList();
      expect(todayRecord.length, 1);
      expect(todayRecord.first.value, 1);
      expect(todayRecord.first.completed, isFalse);
    });

    test('accumulates value when called multiple times today', () {
      final habit = makeHabit(targetValue: 5);
      final step1 = updateTodayProgress(habit: habit, addValue: 2);
      final step2 = updateTodayProgress(habit: step1, addValue: 2);

      final record = step2.progress.firstWhere((p) => p.date == todayKey);
      expect(record.value, 4);
      expect(record.completed, isFalse);
    });

    test('marks completed when done reaches target', () {
      final habit = makeHabit(targetValue: 3);
      final updated = updateTodayProgress(habit: habit, addValue: 3);

      final record = updated.progress.firstWhere((p) => p.date == todayKey);
      expect(record.completed, isTrue);
    });

    test('marks completed when done exceeds target', () {
      final habit = makeHabit(targetValue: 2);
      final updated = updateTodayProgress(habit: habit, addValue: 5);

      expect(
        updated.progress.firstWhere((p) => p.date == todayKey).completed,
        isTrue,
      );
    });

    test('does not modify progress records from other days', () {
      final habit = makeHabit(
        targetValue: 1,
        progress: [completedOn(yesterday)],
      );
      final updated = updateTodayProgress(habit: habit, addValue: 1);

      // Yesterday's record must still be intact
      final yesterdayRecord = updated.progress
          .where((p) => p.date == DateHelper.key(yesterday))
          .toList();
      expect(yesterdayRecord.length, 1);
      expect(yesterdayRecord.first.completed, isTrue);
    });

    test('preserves all other Habit fields unchanged', () {
      final habit = makeHabit(targetValue: 1, id: 'my-id');
      final updated = updateTodayProgress(habit: habit, addValue: 1);

      expect(updated.id, 'my-id');
      expect(updated.name, habit.name);
      expect(updated.targetValue, habit.targetValue);
    });

    test('task habit (target=1): single addValue=1 marks completed', () {
      final habit = makeHabit(targetValue: 1);
      final updated = updateTodayProgress(habit: habit, addValue: 1);

      expect(
        updated.progress.firstWhere((p) => p.date == todayKey).completed,
        isTrue,
      );
    });

    test('only one progress record exists per day after multiple updates', () {
      final habit = makeHabit(targetValue: 10);
      final step1 = updateTodayProgress(habit: habit, addValue: 3);
      final step2 = updateTodayProgress(habit: step1, addValue: 3);

      final todayRecords =
          step2.progress.where((p) => p.date == todayKey).toList();
      expect(todayRecords.length, 1);
    });
  });

  // ─────────────────────────────────────────────────────────────────────────
  // resetTodayProgress()
  // ─────────────────────────────────────────────────────────────────────────
  group('resetTodayProgress()', () {
    test('removes today\'s progress record', () {
      final habit = makeHabit(
        progress: [completedOn(today)],
      );
      final reset = resetTodayProgress(habit: habit);

      final todayRecords =
          reset.progress.where((p) => p.date == todayKey).toList();
      expect(todayRecords, isEmpty);
    });

    test('does nothing when no progress exists for today', () {
      final habit = makeHabit(progress: [completedOn(yesterday)]);
      final reset = resetTodayProgress(habit: habit);

      // Should not throw and yesterday's record should survive
      expect(reset.progress.length, 1);
      expect(reset.progress.first.date, DateHelper.key(yesterday));
    });

    test('keeps progress records from all other days intact', () {
      final twoDaysAgo = today.subtract(const Duration(days: 2));
      final habit = makeHabit(
        progress: [
          completedOn(today),
          completedOn(yesterday),
          completedOn(twoDaysAgo),
        ],
      );
      final reset = resetTodayProgress(habit: habit);

      expect(reset.progress.length, 2); // today removed, other two kept
      expect(
        reset.progress.any((p) => p.date == DateHelper.key(yesterday)),
        isTrue,
      );
      expect(
        reset.progress.any((p) => p.date == DateHelper.key(twoDaysAgo)),
        isTrue,
      );
    });

    test('preserves all other Habit fields unchanged', () {
      final habit = makeHabit(
        targetValue: 5,
        id: 'habit-123',
        progress: [completedOn(today)],
      );
      final reset = resetTodayProgress(habit: habit);

      expect(reset.id, 'habit-123');
      expect(reset.targetValue, 5);
      expect(reset.name, habit.name);
    });

    test('round-trip: reset after update leaves clean state', () {
      final habit = makeHabit(targetValue: 1);
      final afterUpdate = updateTodayProgress(habit: habit, addValue: 1);
      final afterReset = resetTodayProgress(habit: afterUpdate);

      expect(
        afterReset.progress.where((p) => p.date == todayKey).toList(),
        isEmpty,
      );
    });
  });
}
