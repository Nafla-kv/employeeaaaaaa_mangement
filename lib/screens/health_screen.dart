import 'package:demoproject/providers/health_provider.dart';
import 'package:demoproject/providers/location_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HealthProfileScreen extends StatelessWidget {
  const HealthProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
   final health = context.watch<HealthProvider>();
final location = context.watch<LocationProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Health Profile"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            //--------------------------------------------------
            // Profile Header
            //--------------------------------------------------

            const CircleAvatar(
              radius: 45,
              backgroundColor: Colors.teal,
              child: Icon(
                Icons.person,
                color: Colors.white,
                size: 50,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              health.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              health.healthStatus,
              style: TextStyle(
                color: health.isSensitiveGroup
                    ? Colors.red
                    : Colors.green,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 25),

            //--------------------------------------------------
            // Personal Details
            //--------------------------------------------------

            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Personal Information",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const Divider(),

                    buildTile(
                      Icons.person,
                      "Name",
                      health.name,
                    ),

                    buildTile(
                      Icons.cake,
                      "Age",
                      "${health.age} Years",
                    ),

                    buildTile(
                      Icons.people,
                      "Gender",
                      health.gender,
                    ),

                    buildTile(
                      Icons.height,
                      "Height",
                      "${health.height} cm",
                    ),

                    buildTile(
                      Icons.monitor_weight,
                      "Weight",
                      "${health.weight} kg",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            //--------------------------------------------------
            // BMI
            //--------------------------------------------------

            Card(
              elevation: 3,
              child: ListTile(
                leading: const Icon(
                  Icons.favorite,
                  color: Colors.red,
                ),
                title: const Text("BMI"),
                subtitle: Text(
                  "${health.bmi.toStringAsFixed(1)} (${health.bmiStatus})",
                ),
              ),
            ),

            const SizedBox(height: 20),

            //--------------------------------------------------
            // Medical Conditions
            //--------------------------------------------------

            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Medical Conditions",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const Divider(),

                    buildCondition(
                      "Asthma",
                      health.hasAsthma,
                    ),

                    buildCondition(
                      "COPD",
                      health.hasCOPD,
                    ),

                    buildCondition(
                      "Heart Disease",
                      health.hasHeartDisease,
                    ),

                    buildCondition(
                      "Pregnant",
                      health.hasPregnant,
                    ),

                    buildCondition(
                      "Children",
                      health.hasChildren,
                    ),

                    buildCondition(
                      "Elderly",
                      health.hasElderly,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            //--------------------------------------------------
            // Sensitivity
            //--------------------------------------------------

            Card(
              elevation: 3,
              child: ListTile(
                leading: const Icon(
                  Icons.air,
                  color: Colors.teal,
                ),
                title: const Text("Sensitivity Level"),
                subtitle: Text(
                  health.sensitivityLevel,
                ),
              ),
            ),

            const SizedBox(height: 20),

            //--------------------------------------------------
            // AQI Advice
            //--------------------------------------------------
            Card(
  elevation: 3,
  child: ListTile(
    leading: const Icon(
      Icons.air,
      color: Colors.teal,
    ),
    title: const Text("Current AQI"),
    subtitle: Text(
      "${location.currentAQI ?? 'Unknown'}",
    ),
  ),
),
            Card(
              color: Colors.teal.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    const Icon(
                      Icons.tips_and_updates,
                      color: Colors.teal,
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Text(
                       health.getHealthAdvice(location.currentAQI ?? 0,),
                        style: const TextStyle(
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  Widget buildTile(
    IconData icon,
    String title,
    String value,
  ) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: Text(value),
    );
  }

  Widget buildCondition(
    String title,
    bool value,
  ) {
    return ListTile(
      leading: Icon(
        value
            ? Icons.check_circle
            : Icons.cancel,
        color: value
            ? Colors.green
            : Colors.red,
      ),
      title: Text(title),
    );
  }
}