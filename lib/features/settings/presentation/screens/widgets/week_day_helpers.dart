String weekDayKey(int day) {
  switch (day) {
    case DateTime.saturday:
      return 'saturday';
    case DateTime.sunday:
      return 'sunday';
    case DateTime.monday:
      return 'monday';
    default:
      return 'saturday';
  }
}

int weekDayInt(String key) {
  switch (key) {
    case 'sunday':
      return DateTime.sunday;
    case 'monday':
      return DateTime.monday;
    default:
      return DateTime.saturday;
  }
}
