import 'package:demoproject/auth/map_screen.dart';
import 'package:demoproject/providers/health_provider.dart';
import 'package:demoproject/widgets/bottom_bar_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HealthProfileSetupScreen extends StatefulWidget {
  const HealthProfileSetupScreen({super.key});

  @override
  State<HealthProfileSetupScreen> createState() =>
      _HealthProfileSetupScreenState();
}

class _HealthProfileSetupScreenState
    extends State<HealthProfileSetupScreen> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController =TextEditingController();
  final TextEditingController ageController =TextEditingController();
  final TextEditingController heightController =TextEditingController();
  final TextEditingController weightController =TextEditingController();
  String gender = "Female";
  String sensitivityLevel = "Medium";
  bool asthma = false;
  bool copd = false;
  bool heartDisease = false;
  bool pregnant = false;
  bool children = false;
  bool elderly = false;
  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    heightController.dispose();
    weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Health Profile"),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment:CrossAxisAlignment.start,
            children: [
              const Text(
                "Personal Information",
                style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,), ),
              const SizedBox(height: 20),

              buildTextField(
                controller: nameController,
                label: "Name",
                icon: Icons.person,
              ),

              const SizedBox(height: 15),

              buildTextField(
                controller: ageController,
                label: "Age",
                icon: Icons.cake,
                keyboardType:
                    TextInputType.number,
              ),

              const SizedBox(height: 15),

              buildTextField(
                controller: heightController,
                label: "Height (cm)",
                icon: Icons.height,
                keyboardType:
                    TextInputType.number,
              ),

              const SizedBox(height: 15),

              buildTextField(
                controller: weightController,
                label: "Weight (kg)",
                icon: Icons.monitor_weight,
                keyboardType:
                    TextInputType.number,
              ),

              const SizedBox(height: 20),

              const Text(
                "Gender",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              DropdownButtonFormField<String>(

                value: gender,

                decoration: InputDecoration(
                  border:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(12),
                  ),
                ),

                items: const [

                  DropdownMenuItem(
                    value: "Male",
                    child: Text("Male"),
                  ),

                  DropdownMenuItem(
                    value: "Female",
                    child: Text("Female"),
                  ),

                  DropdownMenuItem(
                    value: "Other",
                    child: Text("Other"),
                  ),

                ],

                onChanged: (value) {
                  gender = value!;
                },
              ),

              const SizedBox(height: 25),

              const Text(
                "Medical Conditions",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),
                            buildCheckBox(
                "Asthma",
                asthma,
                (value) {
                  setState(() {
                    asthma = value!;
                  });
                },
              ),

              buildCheckBox(
                "COPD",
                copd,
                (value) {
                  setState(() {
                    copd = value!;
                  });
                },
              ),

              buildCheckBox(
                "Heart Disease",
                heartDisease,
                (value) {
                  setState(() {
                    heartDisease = value!;
                  });
                },
              ),

              buildCheckBox(
                "Pregnant",
                pregnant,
                (value) {
                  setState(() {
                    pregnant = value!;
                  });
                },
              ),

              buildCheckBox(
                "Child (Under 12)",
                children,
                (value) {
                  setState(() {
                    children = value!;
                  });
                },
              ),

              buildCheckBox(
                "Elderly (65+)",
                elderly,
                (value) {
                  setState(() {
                    elderly = value!;
                  });
                },
              ),

              const SizedBox(height: 25),

              const Text(
                "Sensitivity Level",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              DropdownButtonFormField<String>(
                value: sensitivityLevel,

                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(12),
                  ),
                ),

                items: const [

                  DropdownMenuItem(
                    value: "Low",
                    child: Text("Low"),
                  ),

                  DropdownMenuItem(
                    value: "Medium",
                    child: Text("Medium"),
                  ),

                  DropdownMenuItem(
                    value: "High",
                    child: Text("High"),
                  ),
                ],

                onChanged: (value) {
                  setState(() {
                    sensitivityLevel = value!;
                  });
                },
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    padding:
                        const EdgeInsets.symmetric(
                      vertical: 16,
                    ),
                  ),

                  onPressed: () {

                    if (!_formKey.currentState!
                        .validate()) {
                      return;
                    }

                   context.read<HealthProvider>().saveProfile(
  name: nameController.text,
  age: int.parse(ageController.text),
  gender: gender,
  height: double.parse(heightController.text),
  weight: double.parse(weightController.text),
  asthma: asthma,
  copd: copd,
  heartDisease: heartDisease,
  pregnant: pregnant,
  children: children,
  elderly: elderly,
  sensitivityLevel: sensitivityLevel,
);

 Navigator.pushAndRemoveUntil( context, MaterialPageRoute(builder: (_) => const BottomNavScreen(),),
  (route) => false,
);
                  },

                  child: const Text(
                    "Save & Continue",
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
      //-------------------------------------------------------
  // TextField
  //-------------------------------------------------------

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,

      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),

      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "Please enter $label";
        }

        return null;
      },
    );
  }

  //-------------------------------------------------------
  // Checkbox Tile
  //-------------------------------------------------------

  Widget buildCheckBox(
    String title,
    bool value,
    ValueChanged<bool?> onChanged,
  ) {
    return CheckboxListTile(
      value: value,

      title: Text(title),

      activeColor: Colors.teal,

      controlAffinity:
          ListTileControlAffinity.leading,

      onChanged: onChanged,
    );
  }
}