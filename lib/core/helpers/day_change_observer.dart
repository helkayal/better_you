import 'dart:async';

import 'package:flutter/widgets.dart';

class DayChangeObserver with WidgetsBindingObserver {
  final VoidCallback onDayChanged;
  Timer? _midnightTimer;
  int _lastDay;

  DayChangeObserver({required this.onDayChanged})
    : _lastDay = DateTime.now().day;

  void start() {
    WidgetsBinding.instance.addObserver(this);
    _scheduleMidnightTimer();
  }

  void stop() {
    WidgetsBinding.instance.removeObserver(this);
    _midnightTimer?.cancel();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkDayChanged();
    }
  }

  void _checkDayChanged() {
    final today = DateTime.now().day;
    if (today != _lastDay) {
      _lastDay = today;
      onDayChanged();
      _scheduleMidnightTimer();
    }
  }

  void _scheduleMidnightTimer() {
    _midnightTimer?.cancel();
    final now = DateTime.now();
    final nextMidnight = DateTime(now.year, now.month, now.day + 1);
    final duration = nextMidnight.difference(now) + const Duration(seconds: 1);

    _midnightTimer = Timer(duration, () {
      _lastDay = DateTime.now().day;
      onDayChanged();
      _scheduleMidnightTimer();
    });
  }
}
