import '../../../../../core/constants/app_strings.dart';
import '../domain/entities/onboarding_entity.dart';

final List<OnboardingEntity> onboardingPages = [
  OnboardingEntity(
    image: 'assets/images/onboarding_1.png',
    titleKey: AppStrings.onboardingTitle1,
    descriptionKey: AppStrings.onboardingDesc1,
  ),
  OnboardingEntity(
    image: 'assets/images/onboarding_2.png',
    titleKey: AppStrings.onboardingTitle2,
    descriptionKey: AppStrings.onboardingDesc2,
  ),
  OnboardingEntity(
    image: 'assets/images/onboarding_3.png',
    titleKey: AppStrings.onboardingTitle3,
    descriptionKey: AppStrings.onboardingDesc3,
  ),
];
