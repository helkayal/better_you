import 'dart:math' as math;
import 'package:flutter/material.dart';

class TimerPainter extends CustomPainter {
  final double progress;
  final Color color;
  final Color backgroundColor;

  const TimerPainter({
    required this.progress,
    required this.color,
    required this.backgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 6;
    const strokeWidth = 12.0;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = backgroundColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );

    final elapsedProgress = 1.0 - progress;
    const startAngle = -math.pi / 2;
    final sweepAngle = 2 * math.pi * elapsedProgress;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );

    final currentAngle = startAngle + sweepAngle;
    canvas.drawCircle(
      Offset(
        center.dx + radius * math.cos(currentAngle),
        center.dy + radius * math.sin(currentAngle),
      ),
      8,
      Paint()
        ..color = Color.lerp(color, Colors.black, 0.4)!
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(TimerPainter old) => old.progress != progress;
}
