import 'package:flutter/material.dart';
// import 'package:vibration/vibration.dart'; 
// import 'dart:math';
import 'ui/screens/calculator_screen.dart'; 

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}