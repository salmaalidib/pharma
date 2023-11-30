
import 'package:flutter/material.dart';
import 'Screens/homePage.dart';

void main() {
  runApp(const pharma());
}

class pharma extends StatelessWidget {
  const pharma({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

