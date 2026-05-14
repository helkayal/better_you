import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/habit_notification_port.dart';
import '../../domain/entities/habit_factory.dart';
import '../../domain/entities/habit.dart';
import '../../domain/usecases/add_habit.dart';
import '../../domain/usecases/calculate_habit_progress.dart';
import '../../domain/usecases/delete_habit.dart';
import '../../domain/usecases/get_habits.dart';
import '../../domain/usecases/migrate_time_habits.dart';
import '../../domain/usecases/reschedule_on_timezone_change.dart';
import '../../domain/usecases/reset_today_progress.dart';
import '../../domain/usecases/update_habit.dart';
import '../../domain/usecases/update_today_progress.dart';
import 'habit_completion_handler.dart';
import 'habits_state.dart';

class HabitsCubit extends Cubit<HabitsState> {
  final GetHabits getHabits;
  final AddHabit addHabit;
  final UpdateHabit updateHabit;
  final DeleteHabit deleteHabit;

  final HabitNotificationPort _notifications;

  final _celebrationController = StreamController<void>.broadcast();
  Stream<void> get onCelebration => _celebrationController.stream;

  HabitsCubit({
    required this.getHabits,
    required this.addHabit,
    required this.updateHabit,
    required this.deleteHabit,
    required HabitNotificationPort notifications,
  }) : _notifications = notifications,
       super(HabitsInitial());

  Future<void> loadHabits() async {
    emit(HabitsLoading());
    try {
      final raw = await getHabits();
      final (:habits, :migrated) = migrateTimeHabits(raw);

      if (migrated) {
        for (final h in habits) {
          if (!raw.contains(h)) await updateHabit(h);
        }
      }

      final changed = await didTimezoneChange();
      if (changed) {
        for (final h in habits) {
          if (h.reminderEnabled) {
            await _notifications.scheduleHabitNotification(h);
          }
        }
      }

      emit(HabitsLoaded(habits));
    } catch (e) {
      emit(HabitsError(e.toString()));
    }
  }

  Future<void> createHabit(Habit habit) async {
    final newHabit = habit.copyWithGeneratedId();
    await addHabit(newHabit);
    await _notifications.scheduleHabitNotification(newHabit);
    await loadHabits();
  }

  Future<void> editHabit(Habit habit) async {
    final updated = resetTodayProgress(habit: habit);
    await updateHabit(updated);
    await _notifications.scheduleHabitNotification(updated);
    await loadHabits();
  }

  Future<void> removeHabit(String habitId) async {
    await deleteHabit(habitId);
    await _notifications.cancelNotification(habitId);
    await loadHabits();
  }

  Future<void> resetHabit(Habit habit) async {
    final updated = resetTodayProgress(habit: habit);
    await updateHabit(updated);
    await _notifications.scheduleHabitNotification(updated);
    await loadHabits();
  }

  Future<void> incrementHabit(
    Habit habit,
    int value, {
    bool playSounds = true,
  }) async {
    final wasCompleted = CalculateHabitProgress().today(habit).completed;
    final updatedHabit = updateTodayProgress(habit: habit, addValue: value);
    final isNowCompleted = CalculateHabitProgress()
        .today(updatedHabit)
        .completed;

    await updateHabit(updatedHabit);
    await _notifications.scheduleHabitNotification(updatedHabit);

    final result = handleHabitCompletion(
      updatedHabit: updatedHabit,
      wasCompleted: wasCompleted,
      isNowCompleted: isNowCompleted,
      playSounds: playSounds,
      currentState: state,
    );

    await loadHabits();

    if (result.allDone) _celebrationController.add(null);
  }

  HabitProgressResult getTodayProgress(Habit habit) =>
      CalculateHabitProgress().today(habit);

  @override
  Future<void> close() {
    _celebrationController.close();
    return super.close();
  }
}
