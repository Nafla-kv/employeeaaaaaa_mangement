import 'package:flutter/material.dart';

class RecommendationCard extends StatelessWidget {
  final double? route1AQI;
  final double? route2AQI;
  final double? route3AQI;
  final String recommendedRoute;

  const RecommendationCard({
    super.key,
    required this.route1AQI,
    required this.route2AQI,
    required this.route3AQI,
    required this.recommendedRoute,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(
          route1AQI == null
              ? "No Route Selected"
              : "Route A: ${route1AQI!.toStringAsFixed(1)}"
                "\nRoute B: ${route2AQI!.toStringAsFixed(1)}"
                "\nRoute C: ${route3AQI!.toStringAsFixed(1)}"
                "\n\n✅ Recommended: $recommendedRoute",
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}