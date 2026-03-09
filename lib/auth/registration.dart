import 'package:demoproject/providers/userprovider.dart';
import 'package:demoproject/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
    TextEditingController nameController =TextEditingController();
  TextEditingController emailController =TextEditingController();
  TextEditingController passwordController =TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Consumer<Userprovider>(
          builder: (BuildContext context, Userprovider val, Widget? child) { 
            return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
           Text("Name"),
                        SizedBox(height: 15,),
                        TextFormField(
                          controller: nameController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))
                    
                          ),
                        ),
                       
                        SizedBox(height: 20,),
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
                          controller: passwordController,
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
                        Center(
                          child: ElevatedButton(onPressed: ()async {
                          if(emailController.text.isNotEmpty&&passwordController.text.isNotEmpty){
                          val.signup(emailController.text, passwordController.text, context);
          
                          }
          
          
                          Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
                            
                          }, child: Text("SignUp")),
                        )  
                ],
          );
           },
         
        ),
      ),
    );
  }
}