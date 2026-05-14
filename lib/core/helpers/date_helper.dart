import 'package:intl/intl.dart';

class DateHelper {
  static String todayKey() {
    return DateFormat('yyyy-MM-dd').format(DateTime.now());
  }

  static bool isSameWeek(
    DateTime a,
    DateTime b, {
    int weekStartDay = DateTime.monday,
  }) {
    final startA = a.subtract(Duration(days: (a.weekday - weekStartDay) % 7));
    final startB = b.subtract(Duration(days: (b.weekday - weekStartDay) % 7));
    return startA.year == startB.year &&
        startA.month == startB.month &&
        startA.day == startB.day;
  }

  static bool isSameMonth(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month;
  }

  static DateTime parse(String key) {
    return DateTime.parse(key);
  }

  static String key(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  static DateTime previousDay(DateTime date) {
    return date.subtract(const Duration(days: 1));
  }

  static List<DateTime> currentWeekDays({
    int weekStartDay = DateTime.saturday,
  }) {
    final now = DateTime.now();
    final daysBack = (now.weekday - weekStartDay) % 7;
    final start = now.subtract(Duration(days: daysBack));
    return List.generate(7, (i) => start.add(Duration(days: i)));
  }

  static int leadingEmptyDays({int weekStartDay = DateTime.saturday}) {
    final now = DateTime.now();
    final first = DateTime(now.year, now.month, 1);
    return (first.weekday - weekStartDay) % 7;
  }

  static List<DateTime> daysInCurrentMonth() {
    final now = DateTime.now();
    final daysCount = DateTime(now.year, now.month + 1, 0).day;
    return List.generate(
      daysCount,
      (i) => DateTime(now.year, now.month, i + 1),
    );
  }

  static String dayLabel(DateTime date) {
    const labels = {
      DateTime.monday: 'Mon',
      DateTime.tuesday: 'Tue',
      DateTime.wednesday: 'Wed',
      DateTime.thursday: 'Thu',
      DateTime.friday: 'Fri',
      DateTime.saturday: 'Sat',
      DateTime.sunday: 'Sun',
    };
    return labels[date.weekday]!;
  }
}
