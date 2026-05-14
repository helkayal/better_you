import 'package:flutter/material.dart';

import '../cubit/timer_cubit.dart';

class TimerCloseButton extends StatelessWidget {
  final TimerCubit cubit;
  const TimerCloseButton({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        cubit.saveAndClose();
        Navigator.pop(context);
      },
      style: TextButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      child: Text(
        'close',
        style: Theme.of(
          context,
        ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }
}
