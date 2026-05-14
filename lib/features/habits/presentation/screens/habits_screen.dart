import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/di.dart';
import '../../../../core/helpers/day_change_observer.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/widgets/celebration_overlay.dart';
import '../cubit/habits_cubit.dart';
import '../tabs/habit_tab_enum.dart';
import '../tabs/habit_tabs.dart';
import '../views/today_tab_view.dart';
import '../views/all_tab_view.dart';
import '../views/daily_tab_view.dart';
import '../views/weekly_tab_view.dart';
import '../views/monthly_tab_view.dart';
import '../widgets/habit_app_bar.dart';
import '../../../menu/presentation/screens/app_drawer_screen.dart';
import 'habit_navigation_helper.dart';

class HabitsScreen extends StatefulWidget {
  const HabitsScreen({super.key});
  @override
  State<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends State<HabitsScreen> {
  HabitTabEnum _currentTab = HabitTabEnum.today;
  Locale? _locale;
  StreamSubscription<String>? _notificationSub;
  StreamSubscription<void>? _celebrationSub;
  bool _celebrationActive = false;
  late final DayChangeObserver _dayChangeObserver;

  @override
  void initState() {
    super.initState();
    _dayChangeObserver = DayChangeObserver(
      onDayChanged: () => context.read<HabitsCubit>().loadHabits(),
    )..start();
    sl<NotificationService>().getInitialPayload().then((p) {
      if (p != null) _openHabit(p);
    });
    _notificationSub = NotificationService.selectNotificationStream.stream
        .listen(_openHabit);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _celebrationSub ??= context.read<HabitsCubit>().onCelebration.listen((
      _,
    ) async {
      if (!mounted || _celebrationActive) return;
      _celebrationActive = true;
      await CelebrationOverlay.show(context);
      _celebrationActive = false;
    });

    final newLocale = context.locale;
    if (_locale != newLocale) {
      _locale = newLocale;
      if (_locale != null) setState(() {});
    }
  }

  @override
  void dispose() {
    _dayChangeObserver.stop();
    _notificationSub?.cancel();
    _celebrationSub?.cancel();
    super.dispose();
  }

  void _openHabit(String habitId) {
    if (!mounted) return;
    openHabitFromNotification(context: context, habitId: habitId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const HabitAppBar(),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          HabitTabs(
            selected: _currentTab,
            onChanged: (tab) => setState(() => _currentTab = tab),
          ),
          Expanded(
            child: IndexedStack(
              index: _currentTab.index,
              children: const [
                TodayTabView(),
                AllTabView(),
                DailyTabView(),
                WeeklyTabView(),
                MonthlyTabView(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
