import 'package:demoproject/services/aqi_services.dart';
import 'package:demoproject/services/route_services.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class RouteProvider extends ChangeNotifier {
  final AQIService aqiService = AQIService();
  final RouteService routeService = RouteService();

  LatLng? startLocation;
  LatLng? destinationLocation;
  Set<Polyline> polylines = {};
  Set<Marker> markers = {};

  double? routeAverageAQI;
  double? route1AQI;
  double? route2AQI;
  double? route3AQI;

  String recommendedRoute = "";

  bool isCalculatingRouteAQI = false;
  void setDestination(LatLng destination) {
  destinationLocation = destination;

  markers.removeWhere(
    (m) => m.markerId.value == "destination",
  );

  markers.add(
    Marker(
      markerId: const MarkerId("destination"),
      position: destination,
      infoWindow: const InfoWindow(
        title: "Destination",
      ),
    ),
  );

  notifyListeners();
}
 Future<void> drawRoute() async {
  if (startLocation == null || destinationLocation == null) {
    return;
  }

  isCalculatingRouteAQI = true;
  notifyListeners();

  final routes = await routeService.getThreeRoutes(
    startLocation!,
    destinationLocation!,
  );

  if (routes.isEmpty) {
    isCalculatingRouteAQI = false;
    notifyListeners();
    return;
  }

  polylines.clear();

  route1AQI = null;
  route2AQI = null;
  route3AQI = null;
  routeAverageAQI = null;
  recommendedRoute = "";

  if (routes.isNotEmpty) {
    route1AQI = await calculateRouteAQI(routes[0]);
  }

  if (routes.length > 1) {
    route2AQI = await calculateRouteAQI(routes[1]);
  }

  if (routes.length > 2) {
    route3AQI = await calculateRouteAQI(routes[2]);
  }

  recommendedRoute = getRecommendedRoute();

  switch (recommendedRoute) {
    case "Route A":
      routeAverageAQI = route1AQI;
      break;

    case "Route B":
      routeAverageAQI = route2AQI;
      break;

    case "Route C":
      routeAverageAQI = route3AQI;
      break;
  }

  final routeAQIs = [
    route1AQI,
    route2AQI,
    route3AQI,
  ];

  for (int i = 0; i < routes.length; i++) {
    polylines.add(
      Polyline(
        polylineId: PolylineId("route_$i"),
        points: routes[i],
        color: getRouteColor(routeAQIs[i]),
        width: (recommendedRoute == "Route A" && i == 0) ||
                (recommendedRoute == "Route B" && i == 1) ||
                (recommendedRoute == "Route C" && i == 2)
            ? 10
            : 6,
      ),
    );
  }

  isCalculatingRouteAQI = false;
  notifyListeners();
}
Future<void> onMapTap(LatLng position) async {
  if (startLocation == null) {
    startLocation = position;

    markers.add(
      Marker(
        markerId: const MarkerId("start"),
        position: position,
        infoWindow: const InfoWindow(title: "Start"),
      ),
    );
  } else if (destinationLocation == null) {
    setDestination(position);

    await drawRoute();
  } else {
    markers.removeWhere(
      (marker) =>
          marker.markerId.value == "start" ||
          marker.markerId.value == "destination",
    );

    polylines.clear();

    startLocation = position;
    destinationLocation = null;

    markers.add(
      Marker(
        markerId: const MarkerId("start"),
        position: position,
        infoWindow: const InfoWindow(title: "Start"),
      ),
    );
  }

  notifyListeners();
}

  Future<double?> calculateRouteAQI(
    List<LatLng> routePoints,
  ) async {
    double totalAQI = 0;
    int validSamples = 0;

    for (int i = 0; i < routePoints.length; i += 20) {
      final aqi = await aqiService.getAQI(
        routePoints[i].latitude,
        routePoints[i].longitude,
      );

      if (aqi != null) {
        totalAQI += aqi;
        validSamples++;
      }
    }

    if (validSamples == 0) {
      return null;
    }

    return totalAQI / validSamples;
  }

  String getRecommendedRoute() {
    final routes = {
      "Route A": route1AQI ?? 999,
      "Route B": route2AQI ?? 999,
      "Route C": route3AQI ?? 999,
    };

    return routes.entries
        .reduce((a, b) => a.value < b.value ? a : b)
        .key;
  }

  Color getRouteColor(double? aqi) {
    if (aqi == null) {
      return Colors.grey;
    }

    if (aqi <= 50) {
      return Colors.green;
    }

    if (aqi <= 100) {
      return Colors.yellow;
    }

    if (aqi <= 150) {
      return Colors.orange;
    }

    if (aqi <= 200) {
      return Colors.deepOrange;
    }

    return Colors.red;
  }

  String getRouteQuality(double aqi) {
    if (aqi <= 50) {
      return "Clean Route";
    }

    if (aqi <= 100) {
      return "Moderate Route";
    }

    return "Polluted Route";
  }

  String getPollutionScore(double aqi) {
    if (aqi <= 50) {
      return "🟢 Low Pollution";
    }

    if (aqi <= 100) {
      return "🟡 Medium Pollution";
    }

    return "🔴 High Pollution";
  }
}