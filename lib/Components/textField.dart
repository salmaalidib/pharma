import 'package:flutter/material.dart';

class textField extends StatelessWidget {
  textField({this.text,required this.B});
  String? text;
  bool B;
  @override
  Widget build(BuildContext context) {
    return TextField(
      style: TextStyle(color: Colors.grey.shade600),
      obscureText: B,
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
          contentPadding: EdgeInsets.only(left: 8),
          hintText: text,
          hintStyle: TextStyle(color: Colors.grey.shade600),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          )),
    );
  }
}
