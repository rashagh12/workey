import 'package:flutter/material.dart';
import 'package:m_pro/screens/auth/SplashScreen.dart';
//import 'core/theme/app_theme.dart';

void main() {
  runApp(const WorkeyX());
}

class WorkeyX extends StatelessWidget {
  const WorkeyX({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}