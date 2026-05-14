import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/sound_settings_helper.dart';
import '../../../../core/services/audio_service.dart';
import '../../domain/entities/habit.dart';
import 'habits_cubit.dart';
import 'timer_state.dart';

class TimerCubit extends Cubit<TimerState> with WidgetsBindingObserver {
  final Habit habit;
  final HabitsCubit habitsCubit;

  Timer? _timer;
  late int _initialRemainingSeconds;
  DateTime? _pausedAt;
  bool _soundPlayed = false;

  TimerCubit({required this.habit, required this.habitsCubit})
    : super(
        const TimerState(
          remainingSeconds: 0,
          totalTargetSeconds: 1,
          isRunning: false,
        ),
      ) {
    WidgetsBinding.instance.addObserver(this);
    _initializeTimer();
  }

  void _initializeTimer() {
    final progress = habitsCubit.getTodayProgress(habit);
    final isMinutes =
        habit.targetValue < 1440 &&
        habit.targetUnit.toLowerCase().contains('min');
    final totalTargetSeconds = isMinutes
        ? habit.targetValue * 60
        : habit.targetValue;
    final doneSeconds = isMinutes ? progress.done * 60 : progress.done;
    _initialRemainingSeconds = math.max(0, totalTargetSeconds - doneSeconds);
    _soundPlayed = _initialRemainingSeconds == 0;
    emit(
      TimerState(
        remainingSeconds: _initialRemainingSeconds,
        totalTargetSeconds: totalTargetSeconds,
        isRunning: true,
      ),
    );
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (state.remainingSeconds > 0) {
        final next = state.remainingSeconds - 1;
        emit(state.copyWith(remainingSeconds: next));
        if (next == 0 && !_soundPlayed) {
          _soundPlayed = true;
          AudioService().playDone(enabled: areSoundsEnabled());
        }
      } else {
        _timer?.cancel();
        emit(state.copyWith(isRunning: false));
      }
    });
  }

  void toggleTimer() {
    if (state.isRunning) {
      _timer?.cancel();
      emit(state.copyWith(isRunning: false));
    } else {
      emit(state.copyWith(isRunning: true));
      _startTimer();
    }
  }

  void saveAndClose() {
    _timer?.cancel();
    final spent = _initialRemainingSeconds - state.remainingSeconds;
    if (spent > 0) {
      habitsCubit.incrementHabit(habit, spent, playSounds: !_soundPlayed);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      if (this.state.isRunning) {
        _pausedAt = DateTime.now();
        _timer?.cancel();
      }
    } else if (state == AppLifecycleState.resumed) {
      if (this.state.isRunning && _pausedAt != null) {
        final elapsed = DateTime.now().difference(_pausedAt!).inSeconds;
        final newRemaining = math.max(0, this.state.remainingSeconds - elapsed);
        emit(this.state.copyWith(remainingSeconds: newRemaining));
        if (newRemaining > 0) {
          _startTimer();
        } else {
          emit(this.state.copyWith(isRunning: false));
        }
        _pausedAt = null;
      }
    }
  }

  @override
  Future<void> close() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    return super.close();
  }
}
