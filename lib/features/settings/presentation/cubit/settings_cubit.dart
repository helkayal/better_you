import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/settings_local_datasource.dart';
import '../../domain/app_settings.dart';
import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final SettingsLocalDatasource _datasource;

  SettingsCubit(this._datasource)
    : super(SettingsLoaded(_datasource.getSettings()));

  AppSettings get _current => (state as SettingsLoaded).settings;

  void _update(AppSettings updated) {
    _datasource.saveSettings(updated);
    emit(SettingsLoaded(updated));
  }

  void setWeekStartDay(int weekStartDay) =>
      _update(_current.copyWith(weekStartDay: weekStartDay));

  void setThemeMode(ThemeMode mode) =>
      _update(_current.copyWith(themeMode: mode));

  void setSounds(bool value) => _update(_current.copyWith(sounds: value));

  void setShowStreak(bool value) =>
      _update(_current.copyWith(showStreak: value));
}
