import 'package:flutter/material.dart';

class CalendarWeekHeader extends StatelessWidget {
  final List<String> headers;
  const CalendarWeekHeader({super.key, required this.headers});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: headers
          .map(
            (h) => Expanded(
              child: Center(
                child: Text(
                  h,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.45),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
