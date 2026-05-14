import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/habit_enums.dart';
import '../../../../settings/presentation/cubit/settings_cubit.dart';
import '../../../../settings/presentation/cubit/settings_state.dart';
import '../../../domain/entities/habit.dart';
import '../../../domain/usecases/calculate_habit_streak.dart';
import '../../cubit/habits_cubit.dart';
import 'calendar_card.dart';
import 'habit_calendar_helper.dart';
import 'habit_detail_app_bar.dart';
import 'habit_detail_header.dart';
import 'habit_detail_stats.dart';

class HabitDetailBody extends StatelessWidget {
  const HabitDetailBody({
    super.key,
    required this.habit,
    required this.displayMonth,
    required this.onPrevMonth,
    required this.onNextMonth,
  });

  final Habit habit;
  final DateTime displayMonth;
  final VoidCallback onPrevMonth;
  final VoidCallback onNextMonth;

  @override
  Widget build(BuildContext context) {
    final color = Color(habit.colorValue);
    final cubit = context.read<HabitsCubit>();
    final ts = MediaQuery.textScalerOf(context).scale(1);
    final cal = HabitCalendarHelper(habit: habit, displayMonth: displayMonth);
    final streak = CalculateHabitStreak()(habit);
    final totalCompleted = habit.progress.where((p) => p.completed).length;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: HabitDetailAppBar(habit: habit, cubit: cubit, ts: ts),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            HabitDetailHeader(habit: habit, color: color),
            const SizedBox(height: 20),
            Builder(
              builder: (ctx) {
                final s = ctx.watch<SettingsCubit>().state;
                final ws = s is SettingsLoaded
                    ? s.settings.weekStartDay
                    : DateTime.saturday;
                return CalendarCard(
                  displayMonth: displayMonth,
                  daysInMonth: cal.daysInMonth,
                  leadingBlanks: cal.leadingBlanks(ws),
                  weekStartDay: ws,
                  habitColor: color,
                  targetValue: habit.targetValue,
                  isToday: cal.isToday,
                  isActiveDay: cal.isActiveDay,
                  valueForDay: cal.valueForDay,
                  completedForDay: cal.completedForDay,
                  showDots: habit.trackType != HabitTrackType.time,
                  onPrevMonth: onPrevMonth,
                  onNextMonth: onNextMonth,
                );
              },
            ),
            const SizedBox(height: 16),
            HabitDetailStats(
              currentStreak: streak.current,
              longestStreak: streak.longest,
              totalCompleted: totalCompleted,
              color: color,
            ),
          ],
        ),
      ),
    );
  }
}
