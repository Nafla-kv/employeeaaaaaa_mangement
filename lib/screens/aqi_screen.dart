import 'package:demoproject/providers/health_provider.dart';
import 'package:demoproject/providers/location_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AQIScreen extends StatelessWidget {
  const AQIScreen({super.key});

  Color getAQIColor(int aqi) {
    if (aqi <= 50) return Colors.green;
    if (aqi <= 100) return Colors.yellow.shade700;
    if (aqi <= 150) return Colors.orange;
    if (aqi <= 200) return Colors.red;
    if (aqi <= 300) return Colors.purple;
    return Colors.brown;
  }

  @override
  Widget build(BuildContext context) {
    final locationProvider =
        context.watch<LocationProvider>();

    final healthProvider =
        context.watch<HealthProvider>();

    final aqi = locationProvider.currentAQI ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Air Quality"),
        centerTitle: true,
      ),

      body: RefreshIndicator(
        onRefresh: () async {
          await locationProvider.getCurrentLocation();
        },

        child: ListView(
          padding: const EdgeInsets.all(20),

          children: [

            Card(
              elevation: 5,

              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(15),
              ),

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  children: [

                    const Icon(
                      Icons.air,
                      size: 60,
                      color: Colors.teal,
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      "Current AQI",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    CircleAvatar(
                      radius: 50,
                      backgroundColor:
                          getAQIColor(aqi),

                      child: Text(
                        "$aqi",
                        style: const TextStyle(
                          fontSize: 30,
                          color: Colors.white,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      locationProvider.getAQIStatus(aqi),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            Card(
              elevation: 4,

              child: Padding(
                padding:
                    const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    const Text(
                      "Health Advice",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      healthProvider
                          .getHealthAdvice(aqi),
                      style: const TextStyle(
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton.icon(
              onPressed: () async {
                await locationProvider
                    .getCurrentLocation();
              },

              icon: const Icon(Icons.refresh),

              label: const Text("Refresh AQI"),
            ),
          ],
        ),
      ),
    );
  }
}