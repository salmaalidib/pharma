
import 'package:flutter/material.dart';
import 'package:pharma/Screens/login.dart';
import 'package:pharma/Screens/signUp.dart';
import 'package:pharma/Screens/splash.dart';
import 'Screens/homePage.dart';

void main() {
  runApp(pharma());
}

class pharma extends StatelessWidget {
  const pharma({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashScreen(),
    );
  }
}

