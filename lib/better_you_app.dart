import 'package:better_you/config/app_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'config/app_theme.dart';
import 'core/di/di.dart';
import 'features/habits/presentation/screens/habits_screen_provider.dart';
import 'features/onboarding/domain/repositories/onboarding_repository.dart';
import 'features/onboarding/presentation/screens/onboarding_screen_provider.dart';
import 'features/settings/presentation/cubit/settings_cubit.dart';
import 'features/settings/presentation/cubit/settings_state.dart';

class BetterYouApp extends StatelessWidget {
  const BetterYouApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, settingsState) {
        final themeMode = settingsState is SettingsLoaded
            ? settingsState.settings.themeMode
            : AppConfig.defaultThemeMode;

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: AppConfig.appName,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode,
          locale: context.locale,
          supportedLocales: context.supportedLocales,
          localizationsDelegates: context.localizationDelegates,
          builder: (context, child) {
            final mediaQuery = MediaQuery.of(context);
            final isTablet = mediaQuery.size.shortestSide >= 600;
            return MediaQuery(
              data: mediaQuery.copyWith(
                textScaler: isTablet
                    ? const TextScaler.linear(1.45)
                    : mediaQuery.textScaler,
              ),
              child: Builder(
                builder: (innerContext) {
                  return Theme(
                    data: Theme.of(innerContext).copyWith(
                      iconTheme: Theme.of(
                        innerContext,
                      ).iconTheme.copyWith(size: isTablet ? 36.0 : 24.0),
                    ),
                    child: child!,
                  );
                },
              ),
            );
          },
          home:
              AppConfig.enableOnboarding &&
                  sl<OnboardingRepository>().isFirstLaunch()
              ? const OnboardingScreenProvider()
              : const HabitsScreenProvider(),
        );
      },
    );
  }
}
