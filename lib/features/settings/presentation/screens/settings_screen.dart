import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/constants/app_strings.dart';
import '../cubit/settings_cubit.dart';
import '../cubit/settings_state.dart';
import 'widgets/language_picker_sheet.dart';
import 'widgets/localized_segmented_selector.dart';
import 'widgets/nav_row.dart';
import 'widgets/section_title.dart';
import 'widgets/toggle_row.dart';
import 'widgets/week_day_helpers.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        if (state is! SettingsLoaded) return const SizedBox.shrink();
        final settings = state.settings;
        final cubit = context.read<SettingsCubit>();
        final theme = Theme.of(context);

        return Scaffold(
          appBar: AppBar(title: Text(AppStrings.settingsTitle.tr())),
          body: ListView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.largePadding,
              vertical: AppConstants.smallPadding,
            ),
            children: [
              SectionTitle(AppStrings.settingsTheme.tr()),
              const Gap(8),
              LocalizedSegmentedSelector(
                keys: const ['system', 'light', 'dark'],
                labels: [
                  AppStrings.settingsThemeSystem.tr(),
                  AppStrings.settingsThemeLight.tr(),
                  AppStrings.settingsThemeDark.tr(),
                ],
                selectedKey: settings.themeMode.name,
                onChanged: (key) =>
                    cubit.setThemeMode(ThemeMode.values.byName(key)),
              ),
              const Gap(28),
              SectionTitle(AppStrings.settingsWeekStart.tr()),
              const Gap(8),
              LocalizedSegmentedSelector(
                keys: const ['saturday', 'sunday', 'monday'],
                labels: [
                  AppStrings.settingsWeekSaturday.tr(),
                  AppStrings.settingsWeekSunday.tr(),
                  AppStrings.settingsWeekMonday.tr(),
                ],
                selectedKey: weekDayKey(settings.weekStartDay),
                onChanged: (key) => cubit.setWeekStartDay(weekDayInt(key)),
              ),
              const Gap(8),
              Divider(color: theme.dividerColor, height: 40),
              ToggleRow(
                label: AppStrings.settingsSounds.tr(),
                value: settings.sounds,
                onChanged: cubit.setSounds,
              ),
              Divider(color: theme.dividerColor, height: 32),
              ToggleRow(
                label: AppStrings.settingsShowStreak.tr(),
                value: settings.showStreak,
                onChanged: cubit.setShowStreak,
              ),
              Divider(color: theme.dividerColor, height: 32),
              NavRow(
                label: AppStrings.settingsLanguage.tr(),
                trailing: context.locale.languageCode == 'ar'
                    ? AppStrings.settingsLanguageArabic.tr()
                    : AppStrings.settingsLanguageEnglish.tr(),
                onTap: () => LanguagePickerSheet.show(context),
              ),
            ],
          ),
        );
      },
    );
  }
}
