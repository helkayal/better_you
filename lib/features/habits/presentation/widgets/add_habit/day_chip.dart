import 'package:flutter/material.dart';

class DayChip extends StatelessWidget {
  const DayChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(
          label,
          style: TextStyle(
            color: selected
                ? primary
                : theme.textTheme.bodyMedium!.color,
            fontWeight: FontWeight.w600,
          ),
        ),
        selected: selected,
        side: BorderSide.none,
        showCheckmark: false,
        backgroundColor: theme.colorScheme.tertiary.withValues(alpha: 0.15),
        selectedColor: primary.withValues(alpha: 0.2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        onSelected: onSelected,
      ),
    );
  }
}
