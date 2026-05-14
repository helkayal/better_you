import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_constants.dart';
import '../../data/onboarding_data.dart';
import '../cubit/onboarding_cubit.dart';

class OnboardingIndicator extends StatelessWidget {
  const OnboardingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingCubit, int>(
      builder: (context, currentIndex) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            onboardingPages.length,
            (index) => AnimatedContainer(
              duration: AppConstants.defaultAnimationDuration,
              margin: const EdgeInsets.symmetric(
                horizontal: AppConstants.smallMargin / 2,
              ),
              height: 8,
              width: currentIndex == index ? 20 : 8,
              decoration: BoxDecoration(
                color: currentIndex == index
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(
                        context,
                      ).colorScheme.tertiary.withValues(alpha: .4),
                borderRadius: BorderRadius.circular(
                  AppConstants.defaultBorderRadius,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
