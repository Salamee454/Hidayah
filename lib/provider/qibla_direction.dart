import 'dart:math';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class QiblaDirection with ChangeNotifier {
  double? qiblaDirection;
  bool isLoading = true;

  double? get qiblasDirection => qiblaDirection;
  bool get IsLoading => isLoading;

  Future<void> getQiblaDirection() async {
    isLoading = true;
    notifyListeners();

    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) {
        throw Exception("Location permissions are permanently denied");
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      const double kaabalat = 21.4225;
      const double kaabalon = 39.8262;

      qiblaDirection = calculateQiblaAngle(
        position.latitude,
        position.longitude,
        kaabalat,
        kaabalon,
      );
    } catch (e) {
      debugPrint('Error in getting direction: $e');
    }
    isLoading = false;
    notifyListeners();
  }

  double calculateQiblaAngle(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    // Convert to radians
    double phi1 = lat1 * pi / 180.0;
    double phi2 = lat2 * pi / 180.0;
    double deltaLon = (lon2 - lon1) * pi / 180.0;

    double y = sin(deltaLon) * cos(phi2);
    double x = cos(phi1) * sin(phi2) - sin(phi1) * cos(phi2) * cos(deltaLon);
    double bearing = atan2(y, x);

    // Convert to degrees & normalize
    return (bearing * 180.0 / pi + 360) % 360;
  }
}
