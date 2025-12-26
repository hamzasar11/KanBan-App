import 'package:flutter/material.dart';

class AppColors {
  //
  static AppColors instance = AppColors.init();

  AppColors.init();

  AppColors? appColors;

  //
  Color primaryColor = Color(0xFF0391E5);
  Color secondaryColor = Color(0xFF027BC1);
  Color scaffoldColor = Color(0xFFF9F9FB);
  Color textColor = Colors.black;
  Color whiteColor = Colors.white;
  Color blackColor = Colors.black;
  Color textFieldColor = Colors.white;
  Color cursorColor = Colors.black;
  Color fieldHintColor = Colors.black.withOpacity(0.5);
  Color toDoColor = Color(0xFFBBDEFB);
  Color inProgressColor = Color(0xFF80DEEA);
  Color reviewColor = Color(0xFFFFE082);
  Color doneColor = Color(0xFFAED581);
}
