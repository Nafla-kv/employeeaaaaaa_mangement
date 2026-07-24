import 'package:flutter/material.dart';

class RouteAQICard extends StatelessWidget {
  final bool isCalculating;
  final double? routeAverageAQI;
  final String routeQuality;
  final String pollutionScore;

  const RouteAQICard({
    super.key,
    required this.isCalculating,
    required this.routeAverageAQI,
    required this.routeQuality,
    required this.pollutionScore,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(
          isCalculating
              ? "Calculating Route AQI..."
              : routeAverageAQI == null
                  ? "Select Start & Destination"
                  : "Route AQI: ${routeAverageAQI!.toStringAsFixed(1)}"
                    "\n$routeQuality"
                    "\n$pollutionScore",
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}