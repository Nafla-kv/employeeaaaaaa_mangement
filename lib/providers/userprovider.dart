import 'dart:developer';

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
Future<void> getData() async{
  users=[];
  final snapshot = await firestore.get();
  final userList = snapshot.docs.map(
    (user) => UserModel.fromMap(user.data()) ,
  );

   users.addAll(userList);
    log(users.toString());
    notifyListeners();

}
Future<bool> signup(
  String email,
  String password,
  BuildContext context,
) async {
  try {
    await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Signup Successful"),
      ),
    );

    return true;
  } on FirebaseAuthException catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(e.message ?? "Signup Failed"),
      ),
    );

    return false;
  }
}
Future<bool> login(
  String email,
  String password,
  BuildContext context,
) async {
  try {
    await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Login Successful"),
      ),
    );

    return true;
  } on FirebaseAuthException catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(e.message ?? "Login Failed"),
      ),
    );

    return false;
  }
}
}