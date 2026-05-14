import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:better_you/core/constants/app_strings.dart';

import '../cubit/habits_cubit.dart';
import '../views/add_habit_view.dart';

class HabitAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HabitAppBar({super.key});
  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    return AppBar(
      leading: IconButton(
        icon: Icon(
          Icons.menu_rounded,
          size: 32 * textScale,
          color: Theme.of(context).colorScheme.primary,
        ),
        onPressed: () => Scaffold.of(context).openDrawer(),
      ),
      title: Text(
        AppStrings.appName.tr(),
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
          color: Theme.of(context).colorScheme.primary,
          fontSize:
              Theme.of(context).textTheme.headlineLarge!.fontSize! * textScale,
        ),
      ),
      actions: [
        CircleAvatar(
          radius: 20 * textScale,
          backgroundColor: Theme.of(context).colorScheme.primary,
          child: IconButton(
            icon: Icon(
              Icons.add,
              color: Theme.of(context).colorScheme.onPrimary,
              size: 24 * textScale,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (ctx) => BlocProvider.value(
                    value: context.read<HabitsCubit>(),
                    child: const AddHabitView(),
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(width: 8 * textScale),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
