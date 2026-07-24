import 'package:demoproject/providers/location_provider.dart';
import 'package:demoproject/providers/route_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class GoogleMapWidget extends StatelessWidget {
  const GoogleMapWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final locationProvider = context.watch<LocationProvider>();
    final routeProvider = context.watch<RouteProvider>();

    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: locationProvider.currentLocation,
        zoom: 14,
      ),

      myLocationEnabled: true,
      myLocationButtonEnabled: true,

      // RouteProvider now owns all markers
      markers: routeProvider.markers,

      // RouteProvider owns all polylines
      polylines: routeProvider.polylines,

      onMapCreated: locationProvider.onMapCreated,

      // RouteProvider handles map taps
      onTap: routeProvider.onMapTap,

      compassEnabled: true,
      zoomControlsEnabled: false,
      mapToolbarEnabled: false,
    );
  }
}