import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _tzKey = 'last_timezone';

Future<bool> didTimezoneChange() async {
  final prefs = await SharedPreferences.getInstance();
  final tzInfo = await FlutterTimezone.getLocalTimezone();
  final currentTz = tzInfo.identifier;
  final lastTz = prefs.getString(_tzKey);

  if (lastTz == currentTz) return false;

  await prefs.setString(_tzKey, currentTz);
  return true;
}
