import 'package:flutter/material.dart';
import 'package:pharma/Provider/AuthProvider/Database/db_provider.dart';
import 'package:pharma/Services/addCartService.dart';
import 'package:pharma/Styles/Colors.dart';
import 'package:provider/provider.dart';

class AddToCartButton extends StatelessWidget {
 
  final String productId;

  const AddToCartButton({
   
    required this.productId,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
     final databaseProvider = Provider.of<DatabaseProvider>(context);
    return InkWell(
      onTap: () async {
        try {
          // Call the API to add the product to the cart
          String userToken = await databaseProvider.getToken();
          await addCartService().addToCart(userToken, productId, 1);

         
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: primary,
            content: Text('Product added to cart'),
          ));
        } catch (e) {
          print('Error adding to cart: $e');
          // Handle the error as needed
        }
      },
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
              style: TextStyle(fontSize: 17, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}

