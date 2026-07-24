import 'package:demoproject/providers/location_provider.dart';
import 'package:demoproject/providers/route_provider.dart';
import 'package:demoproject/services/search_services.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class SearchProvider extends ChangeNotifier {
  final SearchService searchService = SearchService();

  final TextEditingController searchController =
      TextEditingController();

  List<dynamic> suggestions = [];

  LatLng? destinationLocation;

  void initialize() {
    searchController.addListener(searchPlaces);
  }

  Future<void> searchPlaces() async {
    final text = searchController.text.trim();

    if (text.isEmpty) {
      suggestions.clear();
      notifyListeners();
      return;
    }

    suggestions =
        await searchService.getSuggestions(text);

    notifyListeners();
  }

  Future<void> searchDestination() async {
    final places = await searchService.searchPlace(
      searchController.text,
    );

    if (places.isEmpty) return;

    final coordinate =
        places.first["geometry"]["coordinates"];

    destinationLocation = LatLng(
      coordinate[1],
      coordinate[0],
    );

    suggestions.clear();

    notifyListeners();
  }

  Future<void> selectSuggestion(
  dynamic place,
  BuildContext context,
) async {

  searchController.text =
      place["properties"]["label"];

  final coordinates =
      place["geometry"]["coordinates"];

  final destination = LatLng(
    coordinates[1],
    coordinates[0],
  );

  suggestions.clear();

  FocusScope.of(context).unfocus();

  final locationProvider =
      context.read<LocationProvider>();

  final routeProvider =
      context.read<RouteProvider>();

  // Current location becomes start point
  routeProvider.startLocation =
      locationProvider.currentLocation;

  // Set destination
  routeProvider.setDestination(
    destination,
  );

  // Move map camera
  locationProvider.mapController?.animateCamera(
    CameraUpdate.newLatLngZoom(
      destination,
      15,
    ),
  );

  // Draw route
  await routeProvider.drawRoute();

  notifyListeners();
}

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}