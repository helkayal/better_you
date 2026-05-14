import 'package:hive/hive.dart';

import '../constants/hive_boxes.dart';

bool areSoundsEnabled() {
  try {
    return Hive.box(HiveBoxes.settings).get('sounds', defaultValue: true)
        as bool;
  } catch (_) {
    return true;
  }
}
