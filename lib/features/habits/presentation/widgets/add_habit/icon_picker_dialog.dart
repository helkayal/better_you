import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../config/habit_icons.dart';
import '../../../../../core/constants/app_strings.dart';
import 'icon_grid_item.dart';

class HabitIconPickerDialog extends StatelessWidget {
  final String selectedIcon;
  final ValueChanged<String> onIconSelected;

  const HabitIconPickerDialog({
    super.key,
    required this.selectedIcon,
    required this.onIconSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.shortestSide >= 600;
    final selectedColor = Theme.of(
      context,
    ).colorScheme.primary.withValues(alpha: 0.6);
    final unselectedColor = Theme.of(
      context,
    ).colorScheme.tertiary.withValues(alpha: 0.2);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.habitIcon.tr()),
        leading: IconButton(
          icon: Icon(
            Icons.close,
            size: 24 * MediaQuery.textScalerOf(context).scale(1),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: isTablet ? 600 : double.infinity,
          ),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: HabitIcons.categories.length,
            itemBuilder: (_, i) {
              final category = HabitIcons.categories[i];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.title.tr(),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: category.icons.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 6,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                    itemBuilder: (_, index) {
                      final icon = category.icons[index];
                      return IconGridItem(
                        icon: icon,
                        isSelected: icon == selectedIcon,
                        selectedColor: selectedColor,
                        unselectedColor: unselectedColor,
                        onTap: () {
                          onIconSelected(icon);
                          Navigator.pop(context);
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
