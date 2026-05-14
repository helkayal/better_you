import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../habits/presentation/screens/habits_screen_provider.dart';
import '../../data/onboarding_data.dart';
import '../cubit/onboarding_cubit.dart';

class OnboardingButtons extends StatelessWidget {
  final PageController controller;

  const OnboardingButtons({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingCubit, int>(
      builder: (context, index) {
        final isFirst = index == 0;
        final isLast = index == onboardingPages.length - 1;

        return Padding(
          padding: const EdgeInsets.all(AppConstants.largePadding),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (isFirst)
                const SizedBox.shrink()
              else
                ElevatedButton(
                  onPressed: () => controller.previousPage(
                    duration: AppConstants.defaultAnimationDuration,
                    curve: Curves.easeInOut,
                  ),
                  child: Text(AppStrings.onboardingPrev.tr()),
                ),

              TextButton(
                onPressed: () => _finish(context),
                child: Text(AppStrings.onboardingSkip.tr()),
              ),

              ElevatedButton(
                onPressed: () {
                  if (isLast) {
                    _finish(context);
                  } else {
                    controller.nextPage(
                      duration: AppConstants.defaultAnimationDuration,
                      curve: Curves.easeInOut,
                    );
                  }
                },
                child: Text(
                  isLast
                      ? AppStrings.onboardingGetStarted.tr()
                      : AppStrings.onboardingNext.tr(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _finish(BuildContext context) {
    context.read<OnboardingCubit>().finishOnboarding();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HabitsScreenProvider()),
    );
  }
}
