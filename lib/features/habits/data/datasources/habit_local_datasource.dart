import 'package:hive/hive.dart';
import '../models/habit_model.dart';

abstract class HabitLocalDatasource {
  List<HabitModel> getHabits();
  void addHabit(HabitModel habit);
  void updateHabit(HabitModel habit);
  void deleteHabit(String habitId);
}

class HabitLocalDatasourceImpl implements HabitLocalDatasource {
  final Box box;

  HabitLocalDatasourceImpl(this.box);

  @override
  List<HabitModel> getHabits() {
    return box.values.map((e) => HabitModel.fromMap(Map.from(e))).toList()
      ..sort((a, b) => a.order.compareTo(b.order));
  }

  @override
  void addHabit(HabitModel habit) {
    box.put(habit.id, habit.toMap());
  }

  @override
  void updateHabit(HabitModel habit) {
    box.put(habit.id, habit.toMap());
  }

  @override
  void deleteHabit(String habitId) {
    box.delete(habitId);
  }
}
