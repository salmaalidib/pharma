import 'package:flutter/material.dart';
import 'package:pharma/Screens/login.dart';
import 'package:pharma/Screens/signUp.dart';
import 'package:pharma/Styles/Colors.dart';

class Welcome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: Column(
          children: [
            SizedBox(
              height: 130,
            ),
            Text(
              'Welcome To Pharmacy',
              style: TextStyle(
                  color: Color(0xff443A54),
                  fontSize: 30,
                  fontWeight: FontWeight.w700),
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              'Find your medicine easily',
              style: TextStyle(
                  color: primary, fontSize: 12, fontWeight: FontWeight.w700),
            ),
            Image.asset(
              'assets/photo_2024-01-03_21-52-11.jpg',
              width: 800,
              height: 350,
            ),
            buildButton('Log In', context, () {
              // Navigate to the login screen when Log In is pressed
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MyLogin()),
              );
            }),
            SizedBox(height: 3),
            buildButton('Register', context, () {
              // Navigate to the login screen when Log In is pressed
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MyRegister()),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget buildButton(String text, BuildContext context, Function() onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 40,
        margin: const EdgeInsets.symmetric(vertical: 5),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: primary,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.5),
              spreadRadius: 2,
              blurRadius: 3,
              offset: Offset(0, 2),
            ),
          ],
        ),
        width: 300,
        child: Text(
          text,
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
