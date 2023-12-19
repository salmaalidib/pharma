import 'package:flutter/material.dart';

class rowText extends StatelessWidget {
   rowText( this.leftHandText, this.rightHandText, {
    super.key,
  });
  String? leftHandText;
  String? rightHandText;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          leftHandText!
          ,
          style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold),
        ),
        Text(
          rightHandText!,
          style: TextStyle(
            color: Colors.black,
          ),
        )
      ],
    );
  }
}
