import 'package:demoproject/auth/registration.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordcntrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
                 Text("Email"),
                    SizedBox(height: 15,),
                    TextFormField(
                      controller: emailController,
                       validator: (value) {
                    if(value == null || value.isEmpty)
                      {return 'Email is required';}
                    String pattern =r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$';
                    RegExp regExp=RegExp(pattern);
                    if(!regExp.hasMatch(value)){
                      return 'Enter a Valid Email Address';
                    }
                    return null;
            
                  },
                      decoration: InputDecoration(
                        hintText: "demo@gmail.com",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))
                
                      ),
                    ),
                    SizedBox(height: 20,),
                     Text("Password"),
                    SizedBox(height: 15,),
                    TextFormField(
                      controller: passwordcntrl,
                       validator: (value) {
                    if(value== null||value.isEmpty){
                      return 'Password is required';
                    }
                    if(value.length<8){
                      return 'atleast 8 characters';
                    }
                    return null;
                  },
                      decoration: InputDecoration(
                        
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))
                
                      ),
                    ),
                    SizedBox(height: 50,),
                    // Center(
                    //   child: ElevatedButton(onPressed: () {
                    //   // val.getData();
                    //   val.login(emailController.text, passwordcntrl.text, context);
                    //   Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage(),)) ; 
                    //   }, child: Text("Login")),
                    // ),
                  Center(
                    child: Row(children: [
                     Text("Don't have an account?") ,
                     TextButton(onPressed: () {
                       Navigator.push(context, MaterialPageRoute(builder: (context) => RegistrationScreen(),));
                     }, child: Text("SignUp"))
                    ],),
                  )
                     
                     
              ],
        ),
      ),
    );
  }
}