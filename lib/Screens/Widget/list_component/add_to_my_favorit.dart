import 'package:flutter/material.dart';
import 'package:pharma/Styles/Colors.dart';

class AddToMyFavorit extends StatelessWidget {
  const AddToMyFavorit({
    super.key, required this.onTap,
  });
final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 45,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(
              Icons.favorite_border_outlined,
              color: primary,
            ),
          ),
        ),
      ),
    );
  }
}
