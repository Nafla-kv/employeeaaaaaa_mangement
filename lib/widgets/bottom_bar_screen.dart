import 'package:demoproject/auth/health_profile_screen.dart';
import 'package:demoproject/auth/map_screen.dart';
import 'package:demoproject/screens/aqi_screen.dart';
import 'package:demoproject/screens/health_screen.dart';
import 'package:demoproject/screens/setting_screen.dart';
import 'package:flutter/material.dart';


class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() =>
      _BottomNavScreenState();
}

class _BottomNavScreenState
    extends State<BottomNavScreen> {

  int currentIndex = 0;

  final List<Widget> screens = [
    const MapScreen(),
    const AQIScreen(),
    const HealthProfileScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],

      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,

        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.map),
            label: "Map",
          ),

          NavigationDestination(
            icon: Icon(Icons.air),
            label: "AQI",
          ),

          NavigationDestination(
            icon: Icon(Icons.favorite),
            label: "Health",
          ),

          NavigationDestination(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}