import 'package:demoproject/auth/login.dart';
import 'package:demoproject/auth/signup.dart';
import 'package:demoproject/auth/splsh_screen.dart';
import 'package:demoproject/auth/welcome.dart';
import 'package:demoproject/firebase_options.dart';
import 'package:demoproject/providers/health_provider.dart';
import 'package:demoproject/providers/location_provider.dart';
import 'package:demoproject/providers/route_provider.dart';
import 'package:demoproject/providers/search_provider.dart';
import 'package:demoproject/providers/userprovider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  runApp(const MyApp());
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

 
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Userprovider(),),
        ChangeNotifierProvider(create: (_) => RouteProvider(),),
        ChangeNotifierProvider( create: (_) => LocationProvider(),),
        ChangeNotifierProvider(create: (context) => SearchProvider(),),
        ChangeNotifierProvider(create: (context) => HealthProvider(),)
      ],
      child: MaterialApp(
        title: 'Airnav',
        debugShowCheckedModeBanner: false,
        home: SplashScreen()
         
      ),
    );
  }
}
