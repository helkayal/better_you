import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../app_colors.dart';
import '../app_text_styles.dart';
import 'nav_bar_theme.dart';

ThemeData get darkTheme => ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: AppColors.darkBackground,
  primaryColor: AppColors.primary,
  fontFamily: AppTextStyles.latinFont,
  colorScheme: const ColorScheme.dark(
    primary: AppColors.primary,
    secondary: AppColors.secondary,
    surface: AppColors.darkSurface,
    tertiary: AppColors.darkTextSecondary,
    error: AppColors.danger,
  ),
  appBarTheme: AppBarTheme(
    elevation: 0,
    backgroundColor: AppColors.darkBackground,
    foregroundColor: AppColors.darkTextPrimary,
    centerTitle: true,
    titleTextStyle: AppTextStyles.headlineMedium.copyWith(
      color: AppColors.darkTextPrimary,
    ),
  ),
  cardTheme: CardThemeData(
    color: AppColors.darkCard,
    elevation: 8,
    shadowColor: AppColors.shadowDark,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
    ),
  ),
  textTheme: TextTheme(
    headlineLarge: AppTextStyles.headlineLargeDark,
    titleMedium: AppTextStyles.headlineMedium.copyWith(
      color: AppColors.darkTextPrimary,
    ),
    bodyLarge: AppTextStyles.bodyLarge.copyWith(
      color: AppColors.darkTextPrimary,
    ),
    bodyMedium: AppTextStyles.bodyMedium.copyWith(
      color: AppColors.darkTextSecondary,
    ),
    bodySmall: AppTextStyles.bodySmall.copyWith(
      color: AppColors.darkTextSecondary,
    ),
    labelLarge: AppTextStyles.button.copyWith(color: AppColors.darkBackground),
    displayLarge: AppTextStyles.habitTitle.copyWith(
      color: AppColors.darkTextPrimary,
    ),
    displayMedium: AppTextStyles.habitSubtitle.copyWith(
      color: AppColors.darkTextSecondary,
    ),
    displaySmall: AppTextStyles.progressPercent.copyWith(
      color: AppColors.darkTextSecondary,
    ),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: AppColors.secondary,
    foregroundColor: AppColors.darkCard,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      backgroundColor: AppColors.secondary,
      foregroundColor: AppColors.darkCard,
      textStyle: AppTextStyles.button.copyWith(color: AppColors.darkCard),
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
    fillColor: AppColors.darkSurface,
    hintStyle: AppTextStyles.bodyMedium.copyWith(
      color: AppColors.darkTextSecondary,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      borderSide: BorderSide.none,
    ),
  ),
  navigationBarTheme: darkNavBarTheme,
  dividerColor: AppColors.darkDivider,
  useMaterial3: true,
);
