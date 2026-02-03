import 'package:flutter/material.dart';

// class AppColor {
//   static const Color primary = Color(0xff8875FF);
//   static const Color background = Color(0xff121212);
//   static const Color navcolor = Color(0xff363636);
//   static const Color surface = Color(0xff1D1D1D);
//   static const Color textprimary = Color(0xffFFFFFF);
//   static const Color textsecondary = Color(0xff979797);
//   static const Color textSecondary1 = Color(0xFFB3B3B3);
//   static const Color error = Color(0xFFFF4949);
// }

class AppTheme {
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: Color(0xff8875FF),
      secondary: Color(0xFFB3B3B3),
      surface: Color(0xff121212),
      error: Color(0xFFFF4949),
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xff8875FF),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xff363636),
    ),

    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.white),
      bodyMedium: TextStyle(color: Color(0xff979797)),
      bodySmall: TextStyle(color: Color(0xff8875FF)),
    ),
  );

  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,

    colorScheme: const ColorScheme.light(
      primary: Color(0xff8875FF),
      surface: Colors.white,

      error: Color(0xffff4949),
    ),

    scaffoldBackgroundColor: Colors.white,

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xff8875FF),
    ),

    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Colors.black),
      bodyLarge: TextStyle(color: Colors.black),
    ),
  );
}

// 0xff979797
// 0xffAFAFAF
