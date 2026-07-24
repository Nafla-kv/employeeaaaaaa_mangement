import 'package:demoproject/auth/welcome.dart';
import 'package:demoproject/providers/health_provider.dart'; // Change if your welcome screen path is different
import 'package:demoproject/screens/health_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() =>
      _SettingsScreenState();
}

class _SettingsScreenState
    extends State<SettingsScreen> {
  bool darkMode = false;
  bool notifications = true;
  bool location = true;

  @override
  Widget build(BuildContext context) {
    final health =
        context.watch<HealthProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),

        children: [

          //----------------------------------
          // Profile Card
          //----------------------------------

          Card(
  child: ListTile(
    leading: const CircleAvatar(
      child: Icon(Icons.person),
    ),
    title: Text(
      health.name.isEmpty
          ? "User"
          : health.name,
    ),
    subtitle: Text(
      FirebaseAuth.instance.currentUser?.email ??
          "",
    ),
  ),
),

const SizedBox(height: 20),

Card(
  child: Column(
    children: [

      ListTile(
        leading: const Icon(
          Icons.favorite,
          color: Colors.red,
        ),
        title: const Text(
          "Health Profile",
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 18,
        ),
        onTap: () {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const HealthProfileScreen(),
            ),
          );

        },
      ),

      const Divider(height: 1),

      ListTile(
        leading: const Icon(
          Icons.air,
          color: Colors.teal,
        ),
        title: const Text(
          "AQI Preferences",
        ),
        subtitle: const Text(
          "Sensitivity & Health Advice",
        ),
      ),

      const Divider(height: 1),

      ListTile(
        leading: const Icon(
          Icons.info_outline,
        ),
        title: const Text(
          "About AirNav",
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 18,
        ),
        onTap: () {

          showAboutDialog(
            context: context,
            applicationName: "AirNav",
            applicationVersion: "1.0.0",
            applicationLegalese:
                "Air Pollution Monitoring & Safe Route Recommendation",
          );

        },
      ),
    ],
  ),
),

const SizedBox(height: 30),

SizedBox(
  width: double.infinity,

  child: ElevatedButton.icon(

    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.red,
      foregroundColor: Colors.white,
      minimumSize:
          const Size(double.infinity, 50),
    ),

    icon: const Icon(Icons.logout),

    label: const Text(
      "Logout",
    ),

    onPressed: () async {

      await FirebaseAuth.instance.signOut();

      if (!context.mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const WelcomeScreen(),
        ),
        (route) => false,
      );

    },
  ),
),
        ],
      ),
    );
  }
}