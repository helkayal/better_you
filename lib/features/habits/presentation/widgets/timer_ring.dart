import 'package:flutter/material.dart';

import '../../domain/entities/habit.dart';
import '../cubit/timer_state.dart';
import 'timer_painter.dart';

class TimerRing extends StatelessWidget {
  final TimerState state;
  final Color color;
  final Habit habit;
  final String Function(int, String) formatTime;

  const TimerRing({
    super.key,
    required this.state,
    required this.color,
    required this.habit,
    required this.formatTime,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 280,
          height: 280,
          child: CustomPaint(
            painter: TimerPainter(
              progress: state.progressPercent,
              color: color,
              backgroundColor: color.withValues(alpha: .1),
            ),
          ),
        ),
        Text(
          formatTime(state.remainingSeconds, habit.targetUnit),
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
