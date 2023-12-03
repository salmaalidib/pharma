
import 'package:flutter/material.dart';
import 'Screens/homePage.dart';

void main() {
  runApp(const pharma());
}

class pharma extends StatelessWidget {
  const pharma({super.key});

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return MaterialApp(
      home: homePage(),
=======
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
>>>>>>> 40cbde6378b78573f016ce775da9ec7ca2c62ba2
    );
  }
}

