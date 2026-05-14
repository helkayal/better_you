import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_strings.dart';
import 'section_label.dart';

class HabitReminderSection extends StatelessWidget {
  final bool enabled;
  final String time;
  final ValueChanged<bool> onEnabledChanged;
  final ValueChanged<String> onTimeChanged;

  const HabitReminderSection({
    super.key,
    required this.enabled,
    required this.time,
    required this.onEnabledChanged,
    required this.onTimeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SectionLabel(context: context, text: AppStrings.habitReminder.tr()),
            Switch(
              value: enabled,
              activeThumbColor: Theme.of(context).colorScheme.primary,
              inactiveThumbColor: Theme.of(context).colorScheme.primary,
              trackOutlineColor: WidgetStateProperty.resolveWith<Color>(
                (states) => Theme.of(context).colorScheme.primary,
              ),
              onChanged: onEnabledChanged,
            ),
          ],
        ),
        if (enabled) ...[
          const Gap(16),
          GestureDetector(
            onTap: () async {
              final currentTd = TimeOfDay(
                hour: int.tryParse(time.split(':')[0]) ?? 9,
                minute: int.tryParse(time.split(':')[1]) ?? 0,
              );
              final picked = await showTimePicker(
                context: context,
                initialTime: currentTd,
              );
              if (picked != null) {
                final h = picked.hour.toString().padLeft(2, '0');
                final m = picked.minute.toString().padLeft(2, '0');
                onTimeChanged('$h:$m');
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.surfaceContainerHighest.withValues(alpha: .5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppStrings.habitReminder.tr(),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Text(
                    TimeOfDay(
                      hour: int.tryParse(time.split(':')[0]) ?? 9,
                      minute: int.tryParse(time.split(':')[1]) ?? 0,
                    ).format(context),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
