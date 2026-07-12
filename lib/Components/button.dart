import 'package:flutter/material.dart';
import 'package:pharma/Styles/Colors.dart';

Widget customButton(
    {VoidCallback? tap,
    bool? status = false,
    String? text = 'save',
    BuildContext? context}) {
  return GestureDetector(
    onTap: status == true ? null : tap,
    child: Container(
      height: 40,
      margin: const EdgeInsets.symmetric(vertical: 15),
      alignment: Alignment.center,
      decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.5),
              spreadRadius: 2,
              blurRadius: 3,
              offset: Offset(0, 2),
            ),
          ],
          color: status == false ? primary : Colors.grey,
          borderRadius: BorderRadius.circular(18)),
      width: MediaQuery.of(context!).size.width,
      child: Text(status == false ? text! : 'Please Wait..',
          style: TextStyle(color: Colors.white, fontSize: 18)),
    ),
  );
}
