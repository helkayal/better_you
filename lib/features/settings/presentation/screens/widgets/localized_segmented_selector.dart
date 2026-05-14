import 'package:flutter/material.dart';

class LocalizedSegmentedSelector extends StatelessWidget {
  const LocalizedSegmentedSelector({
    super.key,
    required this.keys,
    required this.labels,
    required this.selectedKey,
    required this.onChanged,
  }) : assert(keys.length == labels.length);

  final List<String> keys;
  final List<String> labels;
  final String selectedKey;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.tertiary.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: List.generate(keys.length, (i) {
          final key = keys[i];
          final label = labels[i];
          final isSelected = selectedKey == key;

          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(key),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? theme.colorScheme.primary.withValues(alpha: 0.8)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(
                  label,
                  style: TextStyle(
                    color: isSelected
                        ? theme.colorScheme.onPrimary
                        : theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
