import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:demoproject/models/employee_model.dart';
import 'package:flutter/material.dart';

class Employeeprovider extends ChangeNotifier{
  final _firestore = FirebaseFirestore.instance.collection("employee");

  List<EmployeeModel>employees=[];

  Future<void>addData({required EmployeeModel employee})async {
    final employeeDoc = _firestore.doc();
    employee.id=employeeDoc.id;
    await employeeDoc.set(employee.toMap());
    notifyListeners();
  }
  Future<void> getData() async{
  employees=[];
  final snapshot = await _firestore.get();
  final employeeList = snapshot.docs.map(
    (employee) => EmployeeModel.fromMap(employee.data()) ,
  );

   employees.addAll(employeeList);
    log(employees.toString());
    notifyListeners();

}
void deletedata(String taskId){
_firestore.doc(taskId).delete();
employees=[];
getData();
notifyListeners();
}
Future<void> updatedata({required EmployeeModel employees,required String employeeId}) async {
await _firestore.doc(employeeId).update(employees.toMap());
getData();
notifyListeners();
} 

}