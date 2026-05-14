import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';

import '../constants/hive_boxes.dart';
import '../services/habit_notification_port.dart';
import '../services/notification_service.dart';
import '../services/premium_service.dart';
import '../../features/habits/data/datasources/habit_local_datasource.dart';
import '../../features/habits/data/repositories/habit_repository_impl.dart';
import '../../features/habits/domain/repositories/habit_repository.dart';
import '../../features/habits/domain/usecases/add_habit.dart';
import '../../features/habits/domain/usecases/delete_habit.dart';
import '../../features/habits/domain/usecases/get_habits.dart';
import '../../features/habits/domain/usecases/update_habit.dart';
import '../../features/habits/presentation/cubit/habits_cubit.dart';
import '../../features/onboarding/data/repositories/onboarding_repository_impl.dart';
import '../../features/onboarding/domain/repositories/onboarding_repository.dart';
import '../../features/onboarding/presentation/cubit/onboarding_cubit.dart';
import '../../features/settings/data/settings_local_datasource.dart';
import '../../features/settings/presentation/cubit/settings_cubit.dart';

final sl = GetIt.instance;

class DI {
  static Future<void> init() async {
    // Services
    sl.registerLazySingleton<NotificationService>(() => NotificationService());
    sl.registerLazySingleton<HabitNotificationPort>(
        () => sl<NotificationService>());
    sl.registerLazySingleton<PremiumService>(() => PremiumService());

    // Data Sources
    sl.registerLazySingleton<HabitLocalDatasource>(
      () => HabitLocalDatasourceImpl(Hive.box(HiveBoxes.habits)),
    );
    sl.registerLazySingleton<SettingsLocalDatasource>(
      () => SettingsLocalDatasource(Hive.box(HiveBoxes.settings)),
    );

    // Repositories
    sl.registerLazySingleton<HabitRepository>(
      () => HabitRepositoryImpl(sl()),
    );
    sl.registerLazySingleton<OnboardingRepository>(
      () => OnboardingRepositoryImpl(),
    );

    // Use Cases
    sl.registerLazySingleton(() => GetHabits(sl()));
    sl.registerLazySingleton(() => AddHabit(sl()));
    sl.registerLazySingleton(() => UpdateHabit(sl()));
    sl.registerLazySingleton(() => DeleteHabit(sl()));

    // Cubits
    sl.registerFactory(
      () => SettingsCubit(sl()),
    );
    sl.registerFactory(
      () => OnboardingCubit(sl()),
    );
    sl.registerFactory(
      () => HabitsCubit(
        getHabits: sl(),
        addHabit: sl(),
        updateHabit: sl(),
        deleteHabit: sl(),
        notifications: sl(),
      ),
    );
  }
}
