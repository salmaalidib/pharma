import 'package:flutter/material.dart';
import 'package:pharma/Styles/Colors.dart';

class AddToCartButton extends StatelessWidget {
  const AddToCartButton({
    required this.onTap,
    super.key,
  });
final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:  onTap,
      child: Container(
        width: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: primary,
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Add to cart',
              style: TextStyle(
                  fontSize: 17,
                  color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
