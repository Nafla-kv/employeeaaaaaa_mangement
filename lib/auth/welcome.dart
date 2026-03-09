import 'package:demoproject/auth/login.dart';
import 'package:demoproject/auth/registration.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 121, 116, 98),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Employee Tracker",style: TextStyle(fontSize: 40,color: const Color.fromARGB(255, 70, 6, 18)),),
          SizedBox(height: 50,),
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => RegistrationScreen(),));
                    },
                    child: Text("Register")),
                    SizedBox(width: 30,),
                    ElevatedButton(onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                    }, child: Text("Log In"))
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}