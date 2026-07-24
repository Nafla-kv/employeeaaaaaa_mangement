import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:google_maps_flutter/google_maps_flutter.dart';

class RouteService {
  static const String apiKey =
      "eyJvcmciOiI1YjNjZTM1OTc4NTExMTAwMDFjZjYyNDgiLCJpZCI6ImNjMTdiODFmNGZhMTQyNGFiYTUyZjZmODA5ZTMxODRjIiwiaCI6Im11cm11cjY0In0=";

  /// -------------------------------
  /// FASTEST ROUTE
  /// -------------------------------
  Future<List<LatLng>> getSingleRoute(
    LatLng start,
    LatLng end,
  ) async {
    final response = await http.post(
      Uri.parse(
        "https://api.openrouteservice.org/v2/directions/driving-car/geojson",
      ),
      headers: {
        "Authorization": apiKey,
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "coordinates": [
          [start.longitude, start.latitude],
          [end.longitude, end.latitude],
        ]
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final coordinates =
          data["features"][0]["geometry"]["coordinates"];

      return coordinates.map<LatLng>((point) {
        return LatLng(
          point[1].toDouble(),
          point[0].toDouble(),
        );
      }).toList();
    }

    print(response.body);
    return [];
  }

  /// -------------------------------
  /// ROUTE VIA WAYPOINT
  /// -------------------------------
  Future<List<LatLng>> getRouteViaWaypoint(
    LatLng start,
    LatLng waypoint,
    LatLng end,
  ) async {
    final response = await http.post(
      Uri.parse(
        "https://api.openrouteservice.org/v2/directions/driving-car/geojson",
      ),
      headers: {
        "Authorization": apiKey,
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "coordinates": [
          [start.longitude, start.latitude],
          [waypoint.longitude, waypoint.latitude],
          [end.longitude, end.latitude],
        ]
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final coordinates =
          data["features"][0]["geometry"]["coordinates"];

      return coordinates.map<LatLng>((point) {
        return LatLng(
          point[1].toDouble(),
          point[0].toDouble(),
        );
      }).toList();
    }

    print(response.body);
    return [];
  }

  /// -------------------------------
  /// NORTH WAYPOINT
  /// -------------------------------
  LatLng createNorthWaypoint(
    LatLng start,
    LatLng end,
  ) {
    return LatLng(
      (start.latitude + end.latitude) / 2 + 0.02,
      (start.longitude + end.longitude) / 2,
    );
  }

  /// -------------------------------
  /// SOUTH WAYPOINT
  /// -------------------------------
  LatLng createSouthWaypoint(
    LatLng start,
    LatLng end,
  ) {
    return LatLng(
      (start.latitude + end.latitude) / 2 - 0.02,
      (start.longitude + end.longitude) / 2,
    );
  }

  /// -------------------------------
  /// GET THREE ROUTES
  /// -------------------------------
  Future<List<List<LatLng>>> getThreeRoutes(
    LatLng start,
    LatLng end,
  ) async {
    final routeA = await getSingleRoute(
      start,
      end,
    );

    final northWaypoint = createNorthWaypoint(
      start,
      end,
    );

    final southWaypoint = createSouthWaypoint(
      start,
      end,
    );

    final routeB = await getRouteViaWaypoint(
      start,
      northWaypoint,
      end,
    );

    final routeC = await getRouteViaWaypoint(
      start,
      southWaypoint,
      end,
    );

    return [
      routeA,
      routeB,
      routeC,
    ];
  }
}