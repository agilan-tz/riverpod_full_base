import 'package:flutter/material.dart';

class AppTheme {
  ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: 'PTSans',
    primaryColor: Colors.white,
    appBarTheme: AppBarTheme(
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: Colors.black,
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ),

      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
    ),
  );

  ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'PTSans',
    brightness: Brightness.dark,
    primaryColor: Colors.black,
  );
}

