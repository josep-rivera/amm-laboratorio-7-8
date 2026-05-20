import 'package:flutter/material.dart';
import 'package:amm_laboratorio_8/features/auth/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'AMM Laboratorio 8',
      home: LoginScreen(),
    );
  }
}
