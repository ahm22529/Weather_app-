import 'package:flutter/material.dart';

class AppColors {
  static const Color mainColor = Color(0xFF4A90E2);
  static const Color secondaryColor = Color(0xFF50C8FF);
  static const Color whiteColor = Colors.white;
  static const Color blackColor = Color(0xFF00070D);
  static const Color bgGray = Color(0xFFF5F7FA);
  static const Color grayColor = Color(0xFFF5F6F9);
  static const Color textFieldColor = Color(0xFF747581);
  static const Color textDarkGreyColor = Color(0xFF8E8E93);
  static const Color fillColor = Color(0xFFF6F7FB);
  static const Color errorColor = Color(0xFFF44336);
  static const Color successColor = Color(0xFF4CAF50);
  static const Color cardColor = Color(0xFFFFFFFF);
  static const Color scaffoldBg = Color(0xFFE8F4FC);

  static Color textInputBorderColor = const Color.fromRGBO(0, 0, 64, 0).withAlpha(66);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [mainColor, secondaryColor],
  );

  static const LinearGradient skyGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF4A90E2), Color(0xFFA8D8FF), Color(0xFFE8F4FC)],
  );
}
