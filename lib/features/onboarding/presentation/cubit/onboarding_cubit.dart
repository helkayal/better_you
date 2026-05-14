import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/onboarding_repository.dart';

class OnboardingCubit extends Cubit<int> {
  final OnboardingRepository repository;

  OnboardingCubit(this.repository) : super(0);

  void nextPage() => emit(state + 1);

  void setPage(int index) => emit(index);

  Future<void> finishOnboarding() async {
    await repository.completeOnboarding();
  }
}
