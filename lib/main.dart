import 'package:demoproject/auth/login.dart';
import 'package:demoproject/auth/registration.dart';
import 'package:demoproject/auth/welcome.dart';
import 'package:demoproject/firebase_options.dart';
import 'package:demoproject/providers/employeeprovider.dart';
import 'package:demoproject/providers/userprovider.dart';
import 'package:demoproject/screens/home.dart';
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

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Userprovider(),),
        ChangeNotifierProvider(create: (context) => Employeeprovider(),)
      ],
      child: MaterialApp(
        title: 'employee management',
        debugShowCheckedModeBanner: false,
        home: WelcomeScreen()
         
      ),
    );
  }
}
