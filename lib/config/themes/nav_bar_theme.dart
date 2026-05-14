import 'package:flutter/material.dart';
import '../app_colors.dart';

NavigationBarThemeData buildNavBarTheme({
  required Color background,
  required Color iconSelected,
  required Color iconUnselected,
  required Color labelSelected,
  required Color labelUnselected,
  required Color indicator,
}) {
  return NavigationBarThemeData(
    backgroundColor: background,
    elevation: 0,
    indicatorColor: indicator,
    iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((states) {
      if (states.contains(WidgetState.selected)) {
        return IconThemeData(color: iconSelected, size: 26);
      }
      return IconThemeData(color: iconUnselected, size: 24);
    }),
    labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
      if (states.contains(WidgetState.selected)) {
        return TextStyle(color: labelSelected, fontWeight: FontWeight.w600);
      }
      return TextStyle(color: labelUnselected, fontWeight: FontWeight.w400);
    }),
  );
}

NavigationBarThemeData get lightNavBarTheme => buildNavBarTheme(
  background: AppColors.lightBackground,
  iconSelected: AppColors.primary,
  iconUnselected: AppColors.lightTextSecondary,
  labelSelected: AppColors.primary,
  labelUnselected: AppColors.lightTextSecondary,
  indicator: AppColors.primary.withValues(alpha: 0.15),
);

NavigationBarThemeData get darkNavBarTheme => buildNavBarTheme(
  background: AppColors.darkBackground,
  iconSelected: AppColors.primary,
  iconUnselected: AppColors.darkTextSecondary,
  labelSelected: AppColors.primary,
  labelUnselected: AppColors.darkTextSecondary,
  indicator: AppColors.primary.withValues(alpha: 0.25),
);
