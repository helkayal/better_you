import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/constants/hive_boxes.dart';
import '../../domain/repositories/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  static const _boxName = HiveBoxes.settings;
  static const _key = 'is_first_launch';

  @override
  bool isFirstLaunch() {
    final box = Hive.box(_boxName);
    return box.get(_key, defaultValue: true);
  }

  @override
  Future<void> completeOnboarding() async {
    final box = Hive.box(_boxName);
    await box.put(_key, false);
  }
}
