import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xff5669FF);
  static const Color backgroundlight = Color(0xffF2FEFF);
  static const Color backgrounddark = Color(0xff101127);
  static const Color white = Color(0xffffffff);
  static const Color dark = Color(0xff1C1C1C);
  static const Color gray = Color(0xff7B7B7B);
  static const Color red = Color(0xffFF5659);

  static ThemeData lightTheme = ThemeData(
    primaryColor: primary,
    appBarTheme: AppBarTheme(
      backgroundColor: backgroundlight,
      foregroundColor: primary,
      centerTitle: true,
      titleTextStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w500,color: primary),
    ),
    scaffoldBackgroundColor: backgroundlight,
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(color: gray,fontSize: 16, fontWeight: FontWeight.w500),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 1, color: gray),
        borderRadius: BorderRadius.circular(16),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 1, color: gray),
        borderRadius: BorderRadius.circular(16),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 1, color: red),
        borderRadius: BorderRadius.circular(16),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 1, color: red),
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: primary,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: white,
      unselectedItemColor: white),
    textTheme: TextTheme(
      labelSmall:TextStyle(fontSize: 10, fontWeight: FontWeight.w400,color:dark),
      bodySmall:TextStyle(fontSize: 12, fontWeight: FontWeight.w400,color:dark),
      bodyMedium:TextStyle(fontSize: 14, fontWeight: FontWeight.w400,color:dark),
      bodyLarge:TextStyle(fontSize: 16, fontWeight: FontWeight.w500,color:dark),
      titleLarge:TextStyle(fontSize: 20, fontWeight: FontWeight.w500,color:white),
      displayMedium:TextStyle(fontSize: 24, fontWeight: FontWeight.bold,color:white),
    
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primary,
        textStyle: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,fontStyle: FontStyle.italic,decoration:TextDecoration.underline ),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primary,
      foregroundColor: white,
      shape: CircleBorder(side: BorderSide(width: 5,color: white))
      )
  );

  static ThemeData darkTheme = ThemeData();
}
