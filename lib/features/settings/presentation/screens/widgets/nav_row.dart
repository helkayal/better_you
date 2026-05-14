import 'package:flutter/material.dart';
import '../../../../../../core/constants/app_constants.dart';

class NavRow extends StatelessWidget {
  final String label;
  final String trailing;
  final VoidCallback onTap;

  const NavRow({
    super.key,
    required this.label,
    required this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: theme.textTheme.bodyLarge),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  trailing,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.tertiary,
                  ),
                ),
                Icon(Icons.chevron_right, color: theme.colorScheme.tertiary),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
