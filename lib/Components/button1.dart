import 'package:flutter/material.dart';
import 'package:pharma/Styles/Colors.dart';

Widget button1({
  VoidCallback? tap,
    String? text = 'save',
    BuildContext? context}) { return GestureDetector(
    onTap: tap,
    child: Container(
      height: 40,
      margin: const EdgeInsets.symmetric(vertical: 15),
      alignment: Alignment.center,
      decoration: BoxDecoration(
          color: primary ,
          borderRadius: BorderRadius.circular(20)),
      width: MediaQuery.of(context!).size.width/1.5,
      child: Text('text',
          style: TextStyle(color: Colors.white, fontSize: 20.floorToDouble())),
    ),
  );}
