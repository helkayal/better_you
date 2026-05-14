import 'package:flutter/material.dart';

class AppConfig {
  static const String appName = "Better You";
  static const String appNameShort = "BetterYou";

  static const String applicationBundleId = "com.pasitta.betteryou";
  static const String appStoreAppleId = "";

  static const String developerEmail = "helkayal@pasitta.com";

  static const String playStoreUrl =
      "https://play.google.com/store/apps/details?id=$applicationBundleId";

  /// Empty until [appStoreAppleId] is set; use `appStoreUrl.isNotEmpty` before opening.
  static String get appStoreUrl {
    final id = appStoreAppleId.trim();
    if (id.isEmpty) return "";
    return "https://apps.apple.com/app/id$id";
  }

  static const String websiteUrl = "https://pasitta.com/betteryou";
  static const String privacyPolicyUrl =
      "https://pasitta.com/betteryou/privacy-policy";
  static const String termsOfServiceUrl =
      "https://pasitta.com/betteryou/terms-of-service";

  static const bool enableOnboarding = true;
  static const bool enableSettings = true;
  static const bool enableReminders = true;

  static const bool enableLocalization = true;
  static const Locale defaultLocale = Locale('en');
  static const List<Locale> supportedLocales = [Locale('ar'), Locale('en')];

  static const ThemeMode defaultThemeMode = ThemeMode.system;
}
