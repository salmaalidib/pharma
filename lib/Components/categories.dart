import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Categories extends StatelessWidget {
   Categories( {super.key, required this.T});
  String? T;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 80,
        width: 100,
        decoration: BoxDecoration(
            color: Color(0xffFEE4D6), borderRadius: BorderRadius.circular(20)),
        child: Text(T!),
      ),
    );
  }
}
