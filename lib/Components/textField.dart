import 'package:flutter/material.dart';

class textField extends StatelessWidget {
  textField({this.text, required this.B, required this.contoller});
  String? text;
  bool B;
  TextEditingController? contoller;
  @override
  Widget build(BuildContext context) {
    return Padding(
      
      padding: const EdgeInsets.all(4.0),
      child: TextField(
       controller: contoller,
        style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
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
            
            contentPadding: EdgeInsets.only(left: 10),
            hintText: text,
            hintStyle: TextStyle(color: Colors.grey.shade600),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            )),
      ),
    );
  }
}
