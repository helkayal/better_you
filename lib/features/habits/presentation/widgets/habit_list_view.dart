import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/constants/habit_enums.dart';
import '../../domain/entities/habit.dart';
import '../cubit/habits_cubit.dart';
import 'daily_tab/daily_habit_card.dart';
import 'habit_card_actions.dart';
import 'monthly_tab/monthly_habit_card.dart';
import 'weekly_tab/weekly_habit_card.dart';
import '../../../../../core/widgets/snackbar_timer.dart';

class HabitListView extends StatefulWidget {
  final List<Habit> habits;

  const HabitListView({super.key, required this.habits});

  @override
  State<HabitListView> createState() => _HabitListViewState();
}

class _HabitListViewState extends State<HabitListView> {
  final Set<String> _pendingDeletion = {};
  Timer? _snackBarTimer;

  @override
  void dispose() {
    _snackBarTimer?.cancel();
    super.dispose();
  }

  void _onDismissed(BuildContext context, Habit habit) {
    setState(() => _pendingDeletion.add(habit.id));

    final cubit = context.read<HabitsCubit>();
    const duration = Duration(seconds: 3);

    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    _snackBarTimer?.cancel();

    _snackBarTimer = Timer(duration, () {
      messenger.hideCurrentSnackBar();
    });

    messenger
        .showSnackBar(
          SnackBar(
            content: Row(
              children: [
                SnackBarTimer(
                  duration: duration,
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
                const SizedBox(width: 12),
                Text(AppStrings.habitDeleted.tr()),
              ],
            ),
            duration: const Duration(days: 1),
            behavior: SnackBarBehavior.floating,
            action: SnackBarAction(
              label: AppStrings.habitUndo.tr(),
              onPressed: () {
                _snackBarTimer?.cancel();
                if (mounted) setState(() => _pendingDeletion.remove(habit.id));
              },
            ),
          ),
        )
        .closed
        .then((reason) {
          if (reason != SnackBarClosedReason.action &&
              _pendingDeletion.contains(habit.id)) {
            cubit.removeHabit(habit.id);
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    final visible = widget.habits
        .where((h) => !_pendingDeletion.contains(h.id))
        .toList();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: visible.length,
      itemBuilder: (_, i) {
        final habit = visible[i];

        void onAction() {
          if (habit.trackType == HabitTrackType.time) {
            HabitCardActions.navigateToTimer(context, habit);
          } else {
            context.read<HabitsCubit>().incrementHabit(habit, 1);
          }
        }

        void onReset() => context.read<HabitsCubit>().resetHabit(habit);
        void onDismissed() => _onDismissed(context, habit);

        return switch (habit.repeatType) {
          HabitRepeatType.daily => DailyHabitCard(
            habit: habit,
            onAction: onAction,
            onReset: onReset,
            onDismissed: onDismissed,
          ),
          HabitRepeatType.weekly => WeeklyHabitCard(
            habit: habit,
            onAction: onAction,
            onReset: onReset,
            onDismissed: onDismissed,
          ),
          HabitRepeatType.monthly => MonthlyHabitCard(
            habit: habit,
            onAction: onAction,
            onReset: onReset,
            onDismissed: onDismissed,
          ),
        };
      },
    );
  }
}
