import 'package:demoproject/models/employee_model.dart';
import 'package:demoproject/providers/employeeprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UpdateScreen extends StatefulWidget {
  final EmployeeModel employee;
  const UpdateScreen({super.key, required this.employee});

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  TextEditingController emailController =TextEditingController();
  TextEditingController nameController =TextEditingController();
  TextEditingController agecontroller = TextEditingController();
  TextEditingController departmentcontroller = TextEditingController();
  TextEditingController phnumbercontroller = TextEditingController();

  void setData(){
  nameController.text=widget.employee.name;
  agecontroller.text=widget.employee.age;
  departmentcontroller.text=widget.employee.department;
   emailController.text=widget.employee.email;
    phnumbercontroller.text=widget.employee.phonenumber;
}
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setData();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Consumer<Employeeprovider>(
          builder: (BuildContext context, Employeeprovider val, Widget? child) {
            return Column(
            children:  [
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
                      ElevatedButton(onPressed: ()  {
                       val.updatedata(employees: EmployeeModel(
                          name: nameController.text,
                          age: agecontroller.text, 
                          department: departmentcontroller.text,
                          email: emailController.text,
                          phonenumber: phnumbercontroller.text 
                           ), employeeId: widget.employee.id!);
                          Navigator.pop(context);
                      }, child: Text("Update"))
              ],
          
          );
            },
          
        ),
      ),
    );
  }
}