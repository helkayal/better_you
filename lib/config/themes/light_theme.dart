import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../app_colors.dart';
import '../app_text_styles.dart';
import 'nav_bar_theme.dart';

ThemeData get lightTheme => ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: AppColors.lightBackground,
  primaryColor: AppColors.primary,
  fontFamily: AppTextStyles.latinFont,
  colorScheme: const ColorScheme.light(
    primary: AppColors.primary,
    secondary: AppColors.secondary,
    surface: AppColors.lightSurface,
    tertiary: AppColors.lightTextSecondary,
    error: AppColors.danger,
  ),
  appBarTheme: AppBarTheme(
    elevation: 0,
    backgroundColor: AppColors.lightBackground,
    foregroundColor: AppColors.lightTextPrimary,
    centerTitle: true,
    titleTextStyle: AppTextStyles.headlineMedium.copyWith(
      color: AppColors.lightTextPrimary,
    ),
  ),
  cardTheme: CardThemeData(
    color: AppColors.lightCard,
    elevation: 8,
    shadowColor: AppColors.shadowLight,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
    ),
  ),
  textTheme: TextTheme(
    headlineLarge: AppTextStyles.headlineLargeDark,
    titleMedium: AppTextStyles.headlineMedium.copyWith(
      color: AppColors.lightTextPrimary,
    ),
    bodyLarge: AppTextStyles.bodyLarge.copyWith(
      color: AppColors.lightTextPrimary,
    ),
    bodyMedium: AppTextStyles.bodyMedium.copyWith(
      color: AppColors.lightTextSecondary,
    ),
    bodySmall: AppTextStyles.bodySmall.copyWith(
      color: AppColors.lightTextSecondary,
    ),
    labelLarge: AppTextStyles.button,
    displayLarge: AppTextStyles.habitTitle.copyWith(
      color: AppColors.lightTextPrimary,
    ),
    displayMedium: AppTextStyles.habitSubtitle.copyWith(
      color: AppColors.lightTextSecondary,
    ),
    displaySmall: AppTextStyles.progressPercent.copyWith(
      color: AppColors.lightTextSecondary,
    ),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.lightCard,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.lightCard,
      textStyle: AppTextStyles.button,
      padding: const EdgeInsets.symmetric(
        vertical: AppConstants.smallPadding,
        horizontal: AppConstants.smallPadding,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      ),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.lightSurface,
    hintStyle: AppTextStyles.bodyMedium.copyWith(
      color: AppColors.lightTextSecondary,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      borderSide: BorderSide.none,
    ),
  ),
  navigationBarTheme: lightNavBarTheme,
  dividerColor: AppColors.lightDivider,
  useMaterial3: true,
);
