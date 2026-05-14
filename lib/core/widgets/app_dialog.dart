import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'app_dialog_buttons.dart';

class AppDialog extends StatelessWidget {
  final String title;
  final String body;
  final String confirmText;
  final VoidCallback onConfirm;
  final Color? confirmColor;

  const AppDialog({
    super.key,
    required this.title,
    required this.body,
    required this.confirmText,
    required this.onConfirm,
    this.confirmColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      backgroundColor: theme.colorScheme.surface,
      elevation: 10,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/icons/app_icon.png',
              width: 75,
              height: 75,
              fit: BoxFit.fill,
            ),
            const Gap(24),
            Text(
              title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const Gap(12),
            Text(
              body,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const Gap(32),
            AppDialogButtons(
              confirmText: confirmText,
              onConfirm: onConfirm,
              confirmColor: confirmColor,
            ),
          ],
        ),
      ),
    );
  }

  static Future<void> show(
    BuildContext context, {
    required String title,
    required String body,
    required String confirmText,
    required VoidCallback onConfirm,
    Color? confirmColor,
  }) {
    return showDialog(
      context: context,
      builder: (context) => AppDialog(
        title: title,
        body: body,
        confirmText: confirmText,
        onConfirm: onConfirm,
        confirmColor: confirmColor,
      ),
    );
  }
}
