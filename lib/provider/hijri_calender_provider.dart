import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';

class HijriCalenderProvider with ChangeNotifier {
  HijriCalendar today = HijriCalendar.now();

  HijriCalendar get todays => today;

  void updateDate(DateTime date) {
    today = HijriCalendar.now();
    notifyListeners();
  }
}
