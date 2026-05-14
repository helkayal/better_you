import 'dart:math' as math;
import 'package:flutter/material.dart';

class SnackBarTimer extends StatelessWidget {
  final Duration duration;
  final Color color;

  const SnackBarTimer({
    super.key,
    required this.duration,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 24,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0.0, end: 1.0),
        duration: duration,
        builder: (context, value, _) {
          return CustomPaint(
            painter: _SnackBarTimerPainter(
              progress: value,
              color: color,
            ),
          );
        },
      ),
    );
  }
}

class _SnackBarTimerPainter extends CustomPainter {
  final double progress;
  final Color color;

  _SnackBarTimerPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    const strokeWidth = 3.0;

    // Background circle
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = color.withValues(alpha: 0.2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );

    // Progress arc
    final sweepAngle = 2 * math.pi * (1.0 - progress);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      sweepAngle,
      false,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_SnackBarTimerPainter old) => old.progress != progress;
}
