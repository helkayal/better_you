import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_strings.dart';
import 'streak_card.dart';
import 'stat_card.dart';

class HabitDetailStats extends StatelessWidget {
  final int currentStreak;
  final int longestStreak;
  final int totalCompleted;
  final Color color;

  const HabitDetailStats({
    super.key,
    required this.currentStreak,
    required this.longestStreak,
    required this.totalCompleted,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StreakCard(currentStreak: currentStreak, habitColor: color),
        const Gap(12),
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.rocket_launch_outlined,
                value: '$longestStreak',
                label: AppStrings.streakLongest.tr(),
                color: color,
              ),
            ),
            const Gap(12),
            Expanded(
              child: StatCard(
                icon: Icons.check_rounded,
                value: '$totalCompleted',
                label: AppStrings.streakTotalCompleted.tr(),
                color: color,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
