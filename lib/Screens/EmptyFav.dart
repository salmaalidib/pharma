import 'package:flutter/material.dart';

class EmptyFav extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/favorite-01.png'),
            Text(
              'Favorite is Empty',
              style: TextStyle(
                  fontSize: 30,
                  color: const Color.fromARGB(255, 62, 80, 89),
                  fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
