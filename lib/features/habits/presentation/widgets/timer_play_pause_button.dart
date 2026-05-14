import 'package:flutter/material.dart';

import '../cubit/timer_cubit.dart';
import '../cubit/timer_state.dart';

class TimerPlayPauseButton extends StatelessWidget {
  final Color color;
  final TimerState state;
  final TimerCubit cubit;

  const TimerPlayPauseButton({
    super.key,
    required this.color,
    required this.state,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: cubit.toggleTimer,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: .3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Icon(
          state.isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded,
          color: Theme.of(context).colorScheme.surface,
          size: 40,
        ),
      ),
    );
  }
}
