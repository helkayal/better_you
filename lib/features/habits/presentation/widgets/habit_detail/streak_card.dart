import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/constants/app_strings.dart';

class StreakCard extends StatelessWidget {
  const StreakCard({
    super.key,
    required this.currentStreak,
    required this.habitColor,
  });

  final int currentStreak;
  final Color habitColor;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: habitColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Text('🔥', style: TextStyle(fontSize: 32 * textScale)),
          const Gap(16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$currentStreak ${AppStrings.streakDays.tr()}',
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: habitColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                AppStrings.streakCurrent.tr(),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: habitColor.withValues(alpha: 0.8),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
