import 'package:hive_flutter/hive_flutter.dart';

import '../constants/hive_boxes.dart';

class HiveHelper {
  static Future<void> init() async {
    await Hive.openBox(HiveBoxes.habits);
    await Hive.openBox(HiveBoxes.settings);
  }
}
