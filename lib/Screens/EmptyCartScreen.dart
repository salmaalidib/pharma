import 'package:flutter/material.dart';

class EmptyCartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/cart-01-01.png'),
            Text(
              'Your cart is empty.',
              style: TextStyle(fontSize: 30,fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
