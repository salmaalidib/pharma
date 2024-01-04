import 'package:flutter/material.dart';
import 'package:pharma/Styles/Colors.dart';

class textField extends StatelessWidget {
  textField({
    this.text,
    required this.isObscure,
    required this.controller,
    this.icon,
  });

  final String? text;
  final bool isObscure;
  final TextEditingController controller;

  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextField(
        controller: controller,
        style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
        obscureText: isObscure,
        decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(
                color: Colors.grey.shade600,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.black,
              ),
            ),
            contentPadding: EdgeInsets.only(left: 10),
            hintText: text,
            hintStyle: TextStyle(color: Colors.grey.shade600),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            suffixIcon: Icon(
              icon,
              color: primary,
            )
            // Add an icon if provided
            ),
      ),
    );
  }
}
