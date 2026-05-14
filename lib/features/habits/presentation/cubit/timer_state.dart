import 'package:equatable/equatable.dart';

class TimerState extends Equatable {
  final int remainingSeconds;
  final int totalTargetSeconds;
  final bool isRunning;

  const TimerState({
    required this.remainingSeconds,
    required this.totalTargetSeconds,
    required this.isRunning,
  });

  double get progressPercent => totalTargetSeconds == 0
      ? 0.0
      : (remainingSeconds / totalTargetSeconds).clamp(0.0, 1.0);

  TimerState copyWith({
    int? remainingSeconds,
    int? totalTargetSeconds,
    bool? isRunning,
  }) {
    return TimerState(
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      totalTargetSeconds: totalTargetSeconds ?? this.totalTargetSeconds,
      isRunning: isRunning ?? this.isRunning,
    );
  }

  @override
  List<Object> get props => [remainingSeconds, totalTargetSeconds, isRunning];
}
