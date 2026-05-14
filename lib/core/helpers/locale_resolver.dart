import 'package:flutter/material.dart';

import '../../config/app_config.dart';

Locale resolveStartLocale({
  required Locale? savedLocale,
  required Locale deviceLocale,
}) {
  if (savedLocale != null) return savedLocale;

  final supported = AppConfig.supportedLocales.any(
    (l) => l.languageCode == deviceLocale.languageCode,
  );
  return supported
      ? Locale(deviceLocale.languageCode)
      : AppConfig.defaultLocale;
}
