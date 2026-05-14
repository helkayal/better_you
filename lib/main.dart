import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'better_you_app.dart';
import 'config/app_config.dart';
import 'core/di/di.dart';
import 'core/helpers/hive_helper.dart';
import 'core/helpers/locale_resolver.dart';
import 'core/services/notification_service.dart';
import 'core/services/premium_service.dart';
import 'features/settings/presentation/cubit/settings_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Hive.initFlutter();
  await HiveHelper.init();
  await DI.init();

  await sl<NotificationService>().init();
  await sl<NotificationService>().requestPermissions();
  await sl<PremiumService>().init();

  final prefs = await SharedPreferences.getInstance();
  final savedLangCode = prefs.getString('locale');
  final Locale? savedLocale = savedLangCode?.toLocale();

  final deviceLocale = WidgetsBinding.instance.platformDispatcher.locale;

  final startLocale = resolveStartLocale(
    savedLocale: savedLocale,
    deviceLocale: deviceLocale,
  );

  runApp(
    BlocProvider(
      create: (_) => sl<SettingsCubit>(),
      child: EasyLocalization(
        supportedLocales: AppConfig.supportedLocales,
        path: 'assets/translations',
        fallbackLocale: AppConfig.defaultLocale,
        startLocale: startLocale,
        child: const BetterYouApp(),
      ),
    ),
  );
}
