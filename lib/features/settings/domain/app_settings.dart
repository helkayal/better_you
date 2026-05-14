import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AppSettings extends Equatable {
  final int weekStartDay;
  final ThemeMode themeMode;
  final bool sounds;
  final bool showStreak;

  const AppSettings({
    this.weekStartDay = DateTime.saturday,
    this.themeMode = ThemeMode.system,
    this.sounds = true,
    this.showStreak = true,
  });

  AppSettings copyWith({
    int? weekStartDay,
    ThemeMode? themeMode,
    bool? sounds,
    bool? showStreak,
  }) {
    return AppSettings(
      weekStartDay: weekStartDay ?? this.weekStartDay,
      themeMode: themeMode ?? this.themeMode,
      sounds: sounds ?? this.sounds,
      showStreak: showStreak ?? this.showStreak,
    );
  }

  @override
  List<Object?> get props => [weekStartDay, themeMode, sounds, showStreak];
}
