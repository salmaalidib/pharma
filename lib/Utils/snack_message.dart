import 'package:flutter/material.dart';
import 'package:pharma/Styles/Colors.dart';


void showMessage({String? message, BuildContext? context}) {
  ScaffoldMessenger.of(context!).showSnackBar(SnackBar(
      content: Text(
    message!,
    style: TextStyle(color: Colors.white),
  )
  ,backgroundColor: primary,));

}
