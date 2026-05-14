import 'package:flutter/material.dart';

class HabitDayCircle extends StatelessWidget {
  final bool isActive;
  final bool isCompleted;
  final bool isHighlighted;
  final Color habitColor;
  final double? width;
  final double? height;
  final double? borderWidth;
  final Widget? child;

  const HabitDayCircle({
    super.key,
    required this.isActive,
    required this.isCompleted,
    this.isHighlighted = false,
    required this.habitColor,
    this.width,
    this.height,
    this.borderWidth,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    Color borderColor;
    double effectiveBorderWidth;

    if (isHighlighted) {
      borderColor = habitColor;
      effectiveBorderWidth = borderWidth ?? 2;
    } else if (isActive) {
      borderColor = habitColor.withValues(alpha: 0.8);
      effectiveBorderWidth = borderWidth ?? 1.5;
    } else {
      borderColor = Theme.of(
        context,
      ).colorScheme.tertiary.withValues(alpha: 0.15);
      effectiveBorderWidth = 0.8;
    }

    Color fillColor = isCompleted
        ? habitColor.withValues(alpha: 0.75)
        : Colors.transparent;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: fillColor,
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: effectiveBorderWidth),
      ),
      child: child != null ? Center(child: child) : null,
    );
  }
}
