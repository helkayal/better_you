import 'package:timezone/timezone.dart' as tz;

class NotificationTimeHelper {
  static tz.TZDateTime nextInstanceOfTime(
    int hour,
    int minute, {
    bool skipToday = false,
  }) {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (scheduledDate.isBefore(now) || skipToday) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    return scheduledDate;
  }

  static tz.TZDateTime nextInstanceOfWeekday(tz.TZDateTime base, int weekday) {
    tz.TZDateTime scheduledDate = base;
    while (scheduledDate.weekday != weekday) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    return scheduledDate;
  }

  static tz.TZDateTime nextInstanceOfMonth(
    int day,
    int hour,
    int minute, {
    bool skipToday = false,
  }) {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    int validDay = day;

    int maxDaysThisMonth = DateTime(now.year, now.month + 1, 0).day;
    if (validDay > maxDaysThisMonth) validDay = maxDaysThisMonth;

    tz.TZDateTime scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      validDay,
      hour,
      minute,
    );

    if (scheduledDate.isBefore(now) || (skipToday && now.day == validDay)) {
      int nextMonth = now.month + 1;
      int year = now.year;
      if (nextMonth > 12) {
        nextMonth = 1;
        year++;
      }

      int maxDaysNextMonth = DateTime(year, nextMonth + 1, 0).day;
      validDay = day;
      if (validDay > maxDaysNextMonth) validDay = maxDaysNextMonth;

      scheduledDate = tz.TZDateTime(
        tz.local,
        year,
        nextMonth,
        validDay,
        hour,
        minute,
      );
    }
    return scheduledDate;
  }
}
