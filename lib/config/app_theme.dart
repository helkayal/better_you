import 'package:flutter/material.dart';
import 'themes/light_theme.dart' as light;
import 'themes/dark_theme.dart' as dark;

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme => light.lightTheme;
  static ThemeData get darkTheme => dark.darkTheme;
}
