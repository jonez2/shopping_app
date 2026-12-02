import 'package:flutter/material.dart';

class AppThemes {
  static final light = ThemeData(
    brightness: Brightness.light,

    scaffoldBackgroundColor: Colors.lightGreen.shade50,

    cardColor: Colors.grey.shade200,

    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.green,
      brightness: Brightness.light,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: Colors.lightGreen.shade50,
      foregroundColor: Colors.grey.shade900,
      elevation: 0,
    ),
  );

  static final dark = ThemeData(
    brightness: Brightness.dark,

    scaffoldBackgroundColor: Colors.grey.shade900,

    cardColor: Colors.grey.shade800,

    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.green,
      brightness: Brightness.dark,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: Colors.grey.shade900,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
  );
}