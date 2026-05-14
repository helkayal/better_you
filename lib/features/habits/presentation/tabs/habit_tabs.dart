import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_strings.dart';
import 'habit_tab_enum.dart';

class HabitTabs extends StatelessWidget {
  final HabitTabEnum selected;
  final ValueChanged<HabitTabEnum> onChanged;

  const HabitTabs({super.key, required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            TabItem(
              title: AppStrings.tabToday.tr(),
              selected: selected == HabitTabEnum.today,
              onTap: () => onChanged(HabitTabEnum.today),
            ),
            TabItem(
              title: AppStrings.tabAll.tr(),
              selected: selected == HabitTabEnum.all,
              onTap: () => onChanged(HabitTabEnum.all),
            ),
            TabItem(
              title: AppStrings.tabDaily.tr(),
              selected: selected == HabitTabEnum.daily,
              onTap: () => onChanged(HabitTabEnum.daily),
            ),
            TabItem(
              title: AppStrings.tabWeekly.tr(),
              selected: selected == HabitTabEnum.weekly,
              onTap: () => onChanged(HabitTabEnum.weekly),
            ),
            TabItem(
              title: AppStrings.tabMonthly.tr(),
              selected: selected == HabitTabEnum.monthly,
              onTap: () => onChanged(HabitTabEnum.monthly),
            ),
          ],
        ),
      ),
    );
  }
}

class TabItem extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const TabItem({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.25)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(title, style: Theme.of(context).textTheme.titleSmall),
      ),
    );
  }
}
