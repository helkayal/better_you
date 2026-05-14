import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../settings/presentation/cubit/settings_cubit.dart';
import '../../../../settings/presentation/cubit/settings_state.dart';
import 'day_chip.dart';

class WeeklyDaysPicker extends StatelessWidget {
  final List<int> selectedDays;
  final ValueChanged<List<int>> onChanged;

  const WeeklyDaysPicker({
    super.key,
    required this.selectedDays,
    required this.onChanged,
  });

  static final _refMonday = DateTime(2024, 1, 1);

  @override
  Widget build(BuildContext context) {
    final settingsState = context.watch<SettingsCubit>().state;
    final weekStartDay = settingsState is SettingsLoaded
        ? settingsState.settings.weekStartDay
        : DateTime.saturday;

    final locale = EasyLocalization.of(context)?.locale ?? const Locale('en');
    final formatter = DateFormat('E', locale.toString());
    final orderedDays = List.generate(
      7,
      (i) => (weekStartDay - 1 + i) % 7 + 1,
    );

    return Column(
      children: [
        const Gap(16),
        Row(
          children: [
            Text(
              'On these days'.tr(),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const Spacer(),
            Text(
              _selectedDaysText(orderedDays, formatter),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const Gap(4),
          ],
        ),
        const Gap(8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(7, (i) {
              final day = orderedDays[i];
              final label = formatter.format(
                _refMonday.add(Duration(days: day - 1)),
              );
              return DayChip(
                label: label,
                selected: selectedDays.contains(day),
                onSelected: (v) {
                  if (!v && selectedDays.length == 1) return;
                  final updated = List<int>.from(selectedDays);
                  v ? updated.add(day) : updated.remove(day);
                  onChanged(updated);
                },
              );
            }),
          ),
        ),
      ],
    );
  }

  String _selectedDaysText(List<int> orderedDays, DateFormat formatter) {
    if (selectedDays.length == 7) return 'Everyday'.tr();
    if (selectedDays.isEmpty) return 'No days selected'.tr();

    final sortedSelected = List<int>.from(selectedDays)
      ..sort(
        (a, b) => orderedDays.indexOf(a).compareTo(orderedDays.indexOf(b)),
      );

    return sortedSelected
        .map((d) => formatter.format(_refMonday.add(Duration(days: d - 1))))
        .join(', ');
  }
}
