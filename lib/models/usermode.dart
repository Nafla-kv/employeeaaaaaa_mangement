import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  String name;
  String email;
  String password;
  String? id;
  Timestamp createdat;

  UserModel({
    required this.name,
    required this.email,
    required this.password,
     this.id,
    required this.createdat});

 Map<String, dynamic> toMap() {
    return {
      "name": name,
      "email": email,
      "password": password,
      "id": id,
      "createdat": createdat,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map["name"],
      email: map["email"],
      password: map["password"],
      id: map["id"]??"",
      createdat: map["createdat"],
);}


}