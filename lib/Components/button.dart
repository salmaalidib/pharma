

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
          color: status == false ? primary : Colors.grey,
          borderRadius: BorderRadius.circular(18)),
      width: MediaQuery.of(context!).size.width,
      child: Text(status == false ? text! : 'Please Wait..',
          style: TextStyle(color: Colors.white, fontSize: 18)),
    ),
  );
}
