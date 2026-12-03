class Holiday {
  String month;
  int day;
  String name;
  Holiday({required this.name, required this.month, required this.day});
  static bool inSameMonth(Holiday h1, Holiday h2) => h1.month == h2.month;
  static double avgDate(List<Holiday> holidays) {
    double sum = 0;
    for (Holiday i in holidays) {
      sum += i.day;
    }
    return sum / holidays.length;
  }
}

void main() {
  Holiday h1 = Holiday(name: 'IndependenceDay', month: 'july', day: 4);
  Holiday h2 = Holiday(name: 'week end', month: 'marc', day: 5);
  print(Holiday.inSameMonth(h1, h2));
  print(Holiday.avgDate([h1, h2]));
}
