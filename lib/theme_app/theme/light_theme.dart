import 'package:flutter/material.dart';

final ThemeData lighttheme = ThemeData.light().copyWith(
  brightness: Brightness.light,
  primaryColor: Colors.blue,
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: AppBarThemeData(color: Colors.blue),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Colors.blue,
  ),
  textTheme: TextTheme(bodyMedium: TextStyle(color: Colors.black)),
);
