import 'package:flutter/material.dart';

class HealthProvider extends ChangeNotifier {
  // Personal Details
  String name = "";
  int age = 0;
  String gender = "";
  String sensitivityLevel = "Medium";

  double height = 0;
  double weight = 0;

  // Medical Conditions
  bool hasAsthma = false;
  bool hasCOPD = false;
  bool hasHeartDisease = false;
  bool hasPregnant = false;
  bool hasChildren = false;
  bool hasElderly = false;

  //---------------------------------
  // Save Health Profile
  //---------------------------------

 void saveProfile({
  required String name,
  required int age,
  required String gender,
  required double height,
  required double weight,
  required bool asthma,
  required bool copd,
  required bool heartDisease,
  required bool pregnant,
  required bool children,
  required bool elderly,
  required String sensitivityLevel,
}) {
  this.name = name;
  this.age = age;
  this.gender = gender;
  this.height = height;
  this.weight = weight;

  hasAsthma = asthma;
  hasCOPD = copd;
  hasHeartDisease = heartDisease;
  hasPregnant = pregnant;
  hasChildren = children;
  hasElderly = elderly;

  this.sensitivityLevel = sensitivityLevel;

  notifyListeners();
}

  //---------------------------------
  // Update Individual Fields
  //---------------------------------

  void updateName(String value) {
    name = value;
    notifyListeners();
  }

  void updateAge(int value) {
    age = value;
    notifyListeners();
  }

  void updateGender(String value) {
    gender = value;
    notifyListeners();
  }

  void updateHeight(double value) {
    height = value;
    notifyListeners();
  }

  void updateWeight(double value) {
    weight = value;
    notifyListeners();
  }

  void updateAsthma(bool value) {
    hasAsthma = value;
    notifyListeners();
  }

  void updateCOPD(bool value) {
    hasCOPD = value;
    notifyListeners();
  }

  void updateHeartDisease(bool value) {
    hasHeartDisease = value;
    notifyListeners();
  }

  void updatePregnant(bool value) {
    hasPregnant = value;
    notifyListeners();
  }

  void updateChildren(bool value) {
    hasChildren = value;
    notifyListeners();
  }

  void updateElderly(bool value) {
    hasElderly = value;
    notifyListeners();
  }

  //---------------------------------
  // Health Risk
  //---------------------------------

  bool get isSensitiveGroup {
    return hasAsthma ||
        hasCOPD ||
        hasHeartDisease ||
        hasPregnant ||
        hasChildren ||
        hasElderly;
  }

  String get healthStatus {
    if (isSensitiveGroup) {
      return "Sensitive Group";
    }

    return "Healthy";
  }

  //---------------------------------
  // AQI Recommendation
  //---------------------------------

  String getHealthAdvice(int aqi) {
    if (aqi <= 50) {
      return "Air quality is good. Outdoor activities are safe.";
    }

    if (aqi <= 100) {
      if (isSensitiveGroup) {
        return "Limit prolonged outdoor activities.";
      }
      return "Air quality is acceptable.";
    }

    if (aqi <= 150) {
      return "Sensitive groups should avoid long outdoor exposure.";
    }

    if (aqi <= 200) {
      return "Reduce outdoor activity and consider wearing a mask.";
    }

    return "Avoid outdoor activities unless absolutely necessary.";
  }

  //---------------------------------
  // BMI
  //---------------------------------

  double get bmi {
    if (height == 0) return 0;

    final h = height / 100;

    return weight / (h * h);
  }

  String get bmiStatus {
    if (bmi == 0) return "";

    if (bmi < 18.5) {
      return "Underweight";
    }

    if (bmi < 25) {
      return "Normal";
    }

    if (bmi < 30) {
      return "Overweight";
    }

    return "Obese";
  }
}