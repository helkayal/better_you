import 'package:flutter/material.dart';
import '../../../../../core/constants/habit_enums.dart';
import 'unit_text_field.dart';

class TargetType extends StatefulWidget {
  const TargetType({
    super.key,
    required this.trackType,
    required this.targetValue,
    required this.targetUnit,
    required this.onValueChanged,
    required this.onUnitChanged,
  });

  final HabitTrackType trackType;
  final int targetValue;
  final String targetUnit;
  final ValueChanged<int> onValueChanged;
  final ValueChanged<String> onUnitChanged;

  @override
  State<TargetType> createState() => _TargetTypeState();
}

class _TargetTypeState extends State<TargetType> {
  late TextEditingController _unitController;

  @override
  void initState() {
    super.initState();
    _unitController = TextEditingController(text: widget.targetUnit);
  }

  @override
  void didUpdateWidget(TargetType old) {
    super.didUpdateWidget(old);
    if (old.targetUnit != widget.targetUnit) {
      _unitController.text = widget.targetUnit;
    }
  }

  @override
  void dispose() {
    _unitController.dispose();
    super.dispose();
  }

  String _formatTime(int minutes) {
    if (minutes < 60) return '$minutes';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    return m == 0 ? '${h}h' : '${h}h ${m}m';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final isTime = widget.trackType == HabitTrackType.time;
    final ts = MediaQuery.textScalerOf(context).scale(1);

    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: Icon(Icons.remove_circle_outline, color: primary),
            onPressed: widget.targetValue > 1
                ? () => widget.onValueChanged(widget.targetValue - 1)
                : null,
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  isTime
                      ? _formatTime(widget.targetValue)
                      : '${widget.targetValue}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 6),
                if (isTime)
                  Text('min', style: theme.textTheme.bodyMedium)
                else
                  UnitTextField(
                    controller: _unitController,
                    onChanged: widget.onUnitChanged,
                    width: 72 * ts,
                  ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.add_circle_outline, color: primary),
            onPressed: () => widget.onValueChanged(widget.targetValue + 1),
          ),
        ],
      ),
    );
  }
}
