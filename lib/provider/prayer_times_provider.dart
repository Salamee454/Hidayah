import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:muslim_pro_replica/models/prayertimes.dart';

class PrayerTimesProvider with ChangeNotifier {
  Prayertimes? prayertimes;
  var isLoading = false;
  String? locationname;

  Prayertimes? get prayerTimes => prayertimes;
  bool get isloading => isLoading;

  Future<void> fetchPrayertimes() async {
    isLoading = true;
    notifyListeners();

    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Permission Denied');
        }
      }
      if (permission == LocationPermission.deniedForever) {
        throw Exception('Permission denied forever');
      }
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        locationname = '${place.locality}, ${place.country}';
      }

      // final latitude = position.latitude;
      // final longitude = position.longitude;

      final url =
          'https://api.aladhan.com/v1/timings?latitude=${position.latitude}&longitude=${position.longitude}&method=2';

      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final timings = data['data']['timings'];

        prayertimes = Prayertimes(
          fajr: timings['Fajr'],
          zhuhur: timings['Dhuhr'],
          Asr: timings['Asr'],
          Magrib: timings['Maghrib'],
          Isha: timings['Isha'],
        );
      } else {
        throw Exception('Failed to load prayers');
      }
    } catch (e) {
      throw Exception('Error in Fetching times : $e ');
    }

    isLoading = false;
    notifyListeners();
  }
}
