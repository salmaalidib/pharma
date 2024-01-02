import 'package:flutter/material.dart';
import 'package:pharma/Models/productModel.dart';
import 'package:pharma/Screens/Widget/List.dart';
import 'package:pharma/Services/getProducts.dart';
import 'package:pharma/Styles/Colors.dart';

class Salma extends StatelessWidget {
  Salma({this.text, this.image, this.onTap, this.onDoubleTap});
  String? text;
  String? image;
  VoidCallback? onTap;
  VoidCallback? onDoubleTap;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          highlightColor: primary,
          splashColor: primary,
          onTap: 
            onTap,
          onDoubleTap: onDoubleTap,
          child: Container(
            height: 80,
            width: 100,
            margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: babyBej,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                    color: Color.fromARGB(255, 195, 188, 188),
                    blurRadius: 4,
                    spreadRadius: 2)
              ],
            ),
            child: Padding(
                padding: EdgeInsets.all(8), child: Image.asset('$image')),
          ),
        ),
        Text(
          '$text',
          style: TextStyle(
              color: Color.fromARGB(255, 44, 4, 28),
              fontSize: 13,
              fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
