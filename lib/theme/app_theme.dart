import 'package:flutter/material.dart';

class ThemeConfig {
  static const Color background = Color(0xff0f172a); // Slate oscuro
  static const Color surface = Color(0xff1e293b);    // Elementos secundarios
  static const Color accent = Color(0xff6366f1);     // Indigo para el botón "="
  static const Color textPrimary = Colors.white;

  static final ThemeData darkTheme = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: background,
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(color: textPrimary, fontSize: 20, fontWeight: FontWeight.bold),
      iconTheme: IconThemeData(color: textPrimary),
    ),
    iconTheme: const IconThemeData(color: textPrimary, size: 28),
  );
}