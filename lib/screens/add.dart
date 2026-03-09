import 'package:demoproject/models/employee_model.dart';
import 'package:demoproject/providers/employeeprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddDataScreen extends StatefulWidget {
  const AddDataScreen({super.key});

  @override
  State<AddDataScreen> createState() => _AddDataScreenState();
}

class _AddDataScreenState extends State<AddDataScreen> {
TextEditingController emailController =TextEditingController();
  TextEditingController nameController =TextEditingController();
  TextEditingController agecontroller = TextEditingController();
  TextEditingController departmentcontroller = TextEditingController();
  TextEditingController phnumbercontroller = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Consumer<Employeeprovider>(
          builder: (BuildContext context, Employeeprovider val, Widget? child) {
          return  Column(
            children: [
             Text("name"),
                          SizedBox(height: 15,),
                          TextFormField(
                          controller: nameController,
                          decoration: InputDecoration(
                          
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))
                      
                            ),
                          ),
                          SizedBox(height: 15,),
                           Text("age"),
                          SizedBox(height: 15,),
                          TextFormField(
                          controller: agecontroller,
                          decoration: InputDecoration(
                          
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))
                      
                            ),
                          ),
                          SizedBox(height: 15,),
                           Text("department"),
                          SizedBox(height: 15,),
                          TextFormField(
                          controller: departmentcontroller,
                          decoration: InputDecoration(
                          
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))
                      
                            ),
                          ),
                           SizedBox(height: 15,),
                           Text("email"),
                          SizedBox(height: 15,),
                          TextFormField(
                          controller: emailController,
                          decoration: InputDecoration(
                          
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))
                      
                            ),
                          ),
                           SizedBox(height: 15,),
                           Text("phone number"),
                          SizedBox(height: 15,),
                          TextFormField(
                          controller: phnumbercontroller,
                          decoration: InputDecoration(
                          
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))
                      
                            ),
                          ), 
                           SizedBox(height: 40,),
                    ElevatedButton(onPressed: () {
                     if(nameController.text.isNotEmpty&&agecontroller.text.isNotEmpty&&departmentcontroller.text.isNotEmpty&&emailController.text.isNotEmpty&&phnumbercontroller.text.isNotEmpty){
                   
                    val.addData(employee: EmployeeModel(
                      name: nameController.text, 
                      age: agecontroller.text, 
                      department: departmentcontroller.text,
                      email: emailController.text,
                      phonenumber: phnumbercontroller.text, id: null, 
                     
                      ));
                      val.getData();
                      Navigator.pop(context);

                      }  
                    }, child: Text("Add Data"))
            ],
          );
            },
          
        ),
      ),
    );
  }
}