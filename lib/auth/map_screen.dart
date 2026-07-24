import 'package:demoproject/providers/location_provider.dart';
import 'package:demoproject/providers/route_provider.dart';
import 'package:demoproject/providers/search_provider.dart';
import 'package:demoproject/widgets/current_aqi.dart';
import 'package:demoproject/widgets/google_map.dart';
import 'package:demoproject/widgets/recommendation.dart';
import 'package:demoproject/widgets/route_aqi.dart';
import 'package:demoproject/widgets/search_suggestion.dart';
import 'package:demoproject/widgets/searchbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {

@override
void initState() {
  super.initState();

  Future.microtask(() {
    context.read<LocationProvider>().getCurrentLocation();
    context.read<SearchProvider>().initialize();
  });
}
  
 @override
Widget build(BuildContext context) {
  final locationProvider =
    context.watch<LocationProvider>();
  final searchProvider =
    context.watch<SearchProvider>();
  final routeProvider =
    context.watch<RouteProvider>();  
  return Scaffold(
    appBar: AppBar(
      title: const Text("AirNav Map"),
    ),
    body: Stack(
      children: [

       const GoogleMapWidget(),

        //---------------------------------------
        // Search Bar
        //---------------------------------------

        Positioned(
          top: 20,
          left: 20,
          right: 20,
          child: SearchBarWidget(
            controller: searchProvider.searchController,
            onSearch: searchProvider.searchDestination,
          ),
        ),

        //---------------------------------------
        // Suggestions
        //---------------------------------------

       Positioned(
  top: 75,
  left: 20,
  right: 20,
  child: const SearchSuggestions(),
),

        //---------------------------------------
        // Current AQI
        //---------------------------------------

        Positioned(
          top: 90,
          left: 20,
          right: 20,
          child: CurrentAQICard(
            isLoading: locationProvider.isLoading,
            aqi: locationProvider.currentAQI,
          ),
        ),

        //---------------------------------------
        // Route AQI
        //---------------------------------------

        Positioned(
          top: 170,
          left: 20,
          right: 20,
          child: RouteAQICard(
            isCalculating:
                routeProvider.isCalculatingRouteAQI,

            routeAverageAQI:
                routeProvider.routeAverageAQI,

            routeQuality:
                routeProvider.routeAverageAQI == null
                    ? ""
                    : routeProvider.getRouteQuality(
                        routeProvider.routeAverageAQI!,
                      ),

            pollutionScore:
                routeProvider.routeAverageAQI == null
                    ? ""
                    : routeProvider.getPollutionScore(
                        routeProvider.routeAverageAQI!,
                      ),
          ),
        ),

        //---------------------------------------
        // Recommendation
        //---------------------------------------

        Positioned(
          top: 260,
          left: 20,
          right: 20,
          child: RecommendationCard(
            route1AQI: routeProvider.route1AQI,
            route2AQI: routeProvider.route2AQI,
            route3AQI: routeProvider.route3AQI,
            recommendedRoute:
                routeProvider.recommendedRoute,
          ),
        ),

        //---------------------------------------
        // Legend
        //---------------------------------------

        Positioned(
          bottom: 20,
          left: 20,
          child: Card(
            child: Padding(
              padding:
                  const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: const [

                  Text(
                    "Route Colors",
                    style: TextStyle(
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Row(
                    children: [
                      Icon(Icons.circle,
                          color: Colors.green,
                          size: 12),
                      SizedBox(width: 6),
                      Text("Good"),
                    ],
                  ),

                  Row(
                    children: [
                      Icon(Icons.circle,
                          color: Colors.yellow,
                          size: 12),
                      SizedBox(width: 6),
                      Text("Moderate"),
                    ],
                  ),

                  Row(
                    children: [
                      Icon(Icons.circle,
                          color: Colors.orange,
                          size: 12),
                      SizedBox(width: 6),
                      Text("Unhealthy"),
                    ],
                  ),

                  Row(
                    children: [
                      Icon(Icons.circle,
                          color: Colors.red,
                          size: 12),
                      SizedBox(width: 6),
                      Text("Hazardous"),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
}