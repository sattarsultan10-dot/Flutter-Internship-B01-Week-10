import 'package:flutter/material.dart';

final ThemeData darktheme = ThemeData.dark().copyWith(
  brightness: Brightness.dark,
  primaryColor: Colors.teal,
  scaffoldBackgroundColor: Colors.black,
  appBarTheme: AppBarTheme(color: Colors.teal),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Colors.teal,
  ),
  textTheme: TextTheme(bodyMedium: TextStyle(color: Colors.teal)),
);
