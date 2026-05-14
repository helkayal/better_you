import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/constants/habit_enums.dart';
import 'section_label.dart';
import 'segmented_selector.dart';
import 'target_type.dart';

class HabitTrackSection extends StatelessWidget {
  final String trackType;
  final int targetValue;
  final String targetUnit;
  final ValueChanged<String> onTrackTypeChanged;
  final ValueChanged<int> onTargetValueChanged;
  final ValueChanged<String> onTargetUnitChanged;

  const HabitTrackSection({
    super.key,
    required this.trackType,
    required this.targetValue,
    required this.targetUnit,
    required this.onTrackTypeChanged,
    required this.onTargetValueChanged,
    required this.onTargetUnitChanged,
  });

  String _trackLabel(String key) {
    switch (key) {
      case 'task':
        return AppStrings.trackTask.tr().toLowerCase();
      case 'amount':
        return AppStrings.trackAmount.tr().toLowerCase();
      case 'time':
        return AppStrings.trackTime.tr().toLowerCase();
      default:
        return key;
    }
  }

  String _trackKey(String label) {
    if (label == AppStrings.trackAmount.tr().toLowerCase()) {
      return HabitTrackType.amount.name;
    }
    if (label == AppStrings.trackTime.tr().toLowerCase()) {
      return HabitTrackType.time.name;
    }
    return HabitTrackType.task.name;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(context: context, text: AppStrings.habitTrack.tr()),
        SegmentedSelector(
          key: const ValueKey('track_selector'),
          values: [
            AppStrings.trackTask.tr(),
            AppStrings.trackAmount.tr(),
            AppStrings.trackTime.tr(),
          ],
          selected: _trackLabel(trackType),
          onChanged: (v) {
            final newKey = _trackKey(v);
            onTrackTypeChanged(newKey);
            if (newKey == HabitTrackType.task.name) {
              onTargetValueChanged(1);
              onTargetUnitChanged(AppStrings.actionTimes.tr());
            }
          },
        ),
        if (trackType != HabitTrackType.task.name)
          TargetType(
            key: ValueKey('target_$trackType'),
            trackType: HabitTrackType.values.byName(trackType),
            targetValue: targetValue,
            targetUnit: targetUnit,
            onValueChanged: onTargetValueChanged,
            onUnitChanged: onTargetUnitChanged,
          ),
      ],
    );
  }
}
