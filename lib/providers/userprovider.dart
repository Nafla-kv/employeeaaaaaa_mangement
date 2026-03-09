import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:demoproject/models/usermode.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Userprovider extends ChangeNotifier{
  final firestore = FirebaseFirestore.instance.collection("user");
 final auth = FirebaseAuth.instance;

 List<UserModel>users= [];

 Future<void>addUser({required UserModel users}) async {
  final userDoc = firestore.doc();
  users.id=userDoc.id;
  await userDoc.set(users.toMap());
  notifyListeners();
}
Future<void>signup(String email,String password, BuildContext context)async {
  try{
   await auth.createUserWithEmailAndPassword(email: email, password: password);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login Sucesfully")));
  }
  catch(e){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("error ${e.toString()}")));
  }
 
}
Future <void>login(String email,String password,BuildContext context)async {

  try{
    await auth.signInWithEmailAndPassword(email: email, password: password) ;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login Sucesfully")));
  }
  catch(e){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("error ${e.toString()}")));
  }
}
}