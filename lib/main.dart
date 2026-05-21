import 'package:flutter/material.dart';
import 'package:calculadora/screens/calculator_screen.dart';
import 'package:calculadora/theme/app_theme.dart';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Core Calculator',
      theme: ThemeConfig.darkTheme,
      home: const CalculatorScreen(),
    );
  }
}