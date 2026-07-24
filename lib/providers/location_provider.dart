import 'package:demoproject/services/aqi_services.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationProvider extends ChangeNotifier {
  final AQIService _aqiService = AQIService();

  GoogleMapController? mapController;

  LatLng currentLocation = const LatLng(8.5241, 76.9366);

  int? currentAQI;

  bool isLoading = false;

  //-----------------------------------------
  // Initialize
  //-----------------------------------------

  Future<void> initialize() async {
    await getCurrentLocation();
  }

  //-----------------------------------------
  // Google Map Controller
  //-----------------------------------------

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  //-----------------------------------------
  // Current Location
  //-----------------------------------------

  Future<void> getCurrentLocation() async {
    try {
      isLoading = true;
      notifyListeners();

      LocationPermission permission =
          await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission =
            await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        isLoading = false;
        notifyListeners();
        return;
      }

      final Position position =
          await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      currentLocation = LatLng(
        position.latitude,
        position.longitude,
      );

      currentAQI = await _aqiService.getAQI(
        position.latitude,
        position.longitude,
      );

      mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(
          currentLocation,
          15,
        ),
      );
    } catch (e) {
      debugPrint("Location Error : $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  //-----------------------------------------
  // AQI Status
  //-----------------------------------------

  String getAQIStatus(int aqi) {
    if (aqi <= 50) {
      return "Good";
    }

    if (aqi <= 100) {
      return "Moderate";
    }

    if (aqi <= 150) {
      return "Unhealthy for Sensitive Groups";
    }

    if (aqi <= 200) {
      return "Unhealthy";
    }

    if (aqi <= 300) {
      return "Very Unhealthy";
    }

    return "Hazardous";
  }
}