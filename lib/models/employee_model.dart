class EmployeeModel {
  String name;
  String age;
  String department;
  String phonenumber;
  String email;
  String? id;
  

  EmployeeModel({
    required this.name,
    required this.age,
    required this.department,
    required this.phonenumber,
    required this.email,
     this.id,
    });

 Map<String, dynamic> toMap() {
    return {
      "name": name,
      "age" : age,
      "department":department,
      "phonenumber" : phonenumber,
      "email": email,
      "id": id,
      
    };
  }

  factory EmployeeModel.fromMap(Map<String, dynamic> map) {
    return EmployeeModel(
      name: map["name"],
      age: map["age"],
      department: map["department"],
      phonenumber: map["phonenumber"],
      email: map["email"],
      id: map["id"]??"",
      
);}

}