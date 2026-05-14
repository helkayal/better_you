import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/constants/app_strings.dart';

class AddHabitAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isEditing;
  final VoidCallback onSave;
  final VoidCallback? onDelete;

  const AddHabitAppBar({
    super.key,
    required this.isEditing,
    required this.onSave,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    final theme = Theme.of(context);
    return AppBar(
      leadingWidth: 80 * textScale,
      leading: IconButton(
        icon: Icon(Icons.close, size: 24 * textScale),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        isEditing
            ? AppStrings.habitEditTitle.tr()
            : AppStrings.habitAddTitle.tr(),
      ),
      actions: [
        if (isEditing && onDelete != null)
          IconButton(
            icon: Icon(
              Icons.delete_outline,
              color: theme.colorScheme.error,
              size: 26 * textScale,
            ),
            onPressed: onDelete,
          ),
        IconButton(
          onPressed: onSave,
          icon: Icon(
            Icons.save_as,
            color: theme.colorScheme.primary,
            size: 26 * textScale,
          ),
        ),
        SizedBox(width: 16 * textScale),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
