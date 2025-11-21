import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';

class CalenderProvider with ChangeNotifier {
  late HijriCalendar currentMonth;
  List<HijriCalendar> days = [];
  HijriCalendar? selectedDate;

  CalenderProvider() {
    currentMonth = HijriCalendar.now();
    generateMonthdays();
  }
  HijriCalendar get currentMonths => currentMonth;
  List<HijriCalendar> get day => days;

  void generateMonthdays() {
    days.clear();

    var firstDay =
        HijriCalendar()
          ..hYear = currentMonth.hYear
          ..hMonth = currentMonth.hMonth
          ..hDay = 1;

    int monthLength = firstDay.getDaysInMonth(firstDay.hYear, firstDay.hMonth);

    for (int i = 0; i < monthLength; i++) {
      days.add(
        HijriCalendar()
          ..hYear = firstDay.hYear
          ..hMonth = firstDay.hMonth
          ..hDay = i + 1,
      );
      DateTime? gregorian = firstDay.hijriToGregorian(
        firstDay.hYear,
        firstDay.hMonth,
        firstDay.hDay + 1,
      );

      // days.add(HijriCalendar.fromDate(gregorian));
    }
    notifyListeners();
  }

  void selectDate(HijriCalendar date) {
    selectedDate = date;
    notifyListeners();
  }

  void nextMonth() {
    if (currentMonths.hMonth == 12) {
      currentMonths.hMonth = 1;
      currentMonths.hYear += 1;
    } else {
      currentMonths.hMonth += 1;
    }
    generateMonthdays();
    notifyListeners();
  }

  void previousMonth() {
    if (currentMonths.hMonth == 1) {
      currentMonths.hMonth = 12;
      currentMonths.hYear -= 1;
    } else {
      currentMonths.hMonth -= 1;
    }
    generateMonthdays();
    notifyListeners();
  }
}
