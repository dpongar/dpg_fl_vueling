import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Colors.yellow;
  static ThemeData getTheme() {
    return ThemeData(
      primaryColor: primaryColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.black,
        centerTitle: true,
      ),
    );
  }
}
