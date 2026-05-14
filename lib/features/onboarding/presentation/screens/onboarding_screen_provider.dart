import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/di.dart';
import '../cubit/onboarding_cubit.dart';
import 'onboarding_screen.dart';

class OnboardingScreenProvider extends StatelessWidget {
  const OnboardingScreenProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<OnboardingCubit>(),
      child: const OnboardingScreen(),
    );
  }
}
