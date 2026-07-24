import 'package:flutter/material.dart';

class CurrentAQICard extends StatelessWidget {
  final bool isLoading;
  final int? aqi;

  const CurrentAQICard({
    super.key,
    required this.isLoading,
    required this.aqi,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(
          isLoading
              ? "Loading AQI..."
              : "Current AQI: ${aqi ?? 'Unavailable'}",
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}