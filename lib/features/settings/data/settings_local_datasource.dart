import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../domain/app_settings.dart';

class SettingsLocalDatasource {
  final Box _box;

  SettingsLocalDatasource(this._box);

  AppSettings getSettings() {
    return AppSettings(
      weekStartDay: _box.get('weekStartDay', defaultValue: DateTime.saturday),
      themeMode: ThemeMode.values.byName(
        _box.get('themeMode', defaultValue: 'system'),
      ),
      sounds: _box.get('sounds', defaultValue: true),
      showStreak: _box.get('showStreak', defaultValue: true),
    );
  }

  void saveSettings(AppSettings settings) {
    _box.put('weekStartDay', settings.weekStartDay);
    _box.put('themeMode', settings.themeMode.name);
    _box.put('sounds', settings.sounds);
    _box.put('showStreak', settings.showStreak);
  }
}
