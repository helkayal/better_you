import '../../../../core/helpers/habit_day_helper.dart';
import '../../../../core/helpers/sound_settings_helper.dart';
import '../../../../core/services/audio_service.dart';
import '../../domain/entities/habit.dart';
import '../../domain/usecases/calculate_habit_progress.dart';
import 'habits_state.dart';

class HabitCompletionResult {
  final bool allDone;
  const HabitCompletionResult({required this.allDone});
}

HabitCompletionResult handleHabitCompletion({
  required Habit updatedHabit,
  required bool wasCompleted,
  required bool isNowCompleted,
  required bool playSounds,
  required HabitsState currentState,
}) {
  final currentHabits = currentState is HabitsLoaded
      ? currentState.habits
            .map((h) => h.id == updatedHabit.id ? updatedHabit : h)
            .toList()
      : [updatedHabit];

  final now = DateTime.now();
  final allDone = !wasCompleted &&
      isNowCompleted &&
      currentHabits
          .where((h) => isHabitActiveOn(h, now))
          .every((h) => CalculateHabitProgress().today(h).completed);

  if (playSounds && !wasCompleted && isNowCompleted) {
    final soundsOn = areSoundsEnabled();
    if (allDone) {
      AudioService().playDayComplete(enabled: soundsOn);
    } else {
      AudioService().playDone(enabled: soundsOn);
    }
  } else if (allDone) {
    AudioService().playDayComplete(enabled: areSoundsEnabled());
  }

  return HabitCompletionResult(allDone: allDone);
}
