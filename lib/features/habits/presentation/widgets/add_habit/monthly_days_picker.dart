import 'package:flutter/material.dart';

class MonthlyDaysPicker extends StatelessWidget {
  final List<int>? selectedDays;
  final ValueChanged<List<int>> onChanged;

  const MonthlyDaysPicker({
    super.key,
    required this.selectedDays,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 31,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                crossAxisSpacing: 6,
                mainAxisSpacing: 6,
              ),
              itemBuilder: (_, i) {
                final day = i + 1;
                final selected = selectedDays?.contains(day) ?? false;

                return GestureDetector(
                  onTap: () {
                    final current = List<int>.from(selectedDays ?? []);
                    if (current.contains(day)) {
                      current.remove(day);
                    } else {
                      current.add(day);
                    }
                    onChanged(current);
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: selected
                          ? Theme.of(
                              context,
                            ).colorScheme.primary.withValues(alpha: .2)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text('$day'),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
