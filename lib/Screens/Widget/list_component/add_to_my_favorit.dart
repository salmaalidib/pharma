import 'package:flutter/material.dart';
import 'package:pharma/Provider/AuthProvider/Database/db_provider.dart';
import 'package:pharma/Services/addFavSer.dart';
import 'package:pharma/Services/deletfavSer.dart';
import 'package:pharma/Styles/Colors.dart';
import 'package:provider/provider.dart';

class AddToMyFavorit extends StatefulWidget {
  final String productId;

  const AddToMyFavorit({
    required this.productId,
    Key? key,
  }) : super(key: key);

  @override
  _AddToMyFavoritState createState() => _AddToMyFavoritState();
}

class _AddToMyFavoritState extends State<AddToMyFavorit> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final databaseProvider = Provider.of<DatabaseProvider>(context);

    return InkWell(
      onTap: () async {
        try {
          // Call the API to add/remove the product to favorites
          String userToken = await databaseProvider.getToken();

          if (isFavorite) {
            // Product is currently in favorites, remove it
            await RemoveFromFavoritesService()
                .removeFromFavorites(userToken, widget.productId);
          } else {
            // Product is not in favorites, add it
            await AddToFavoritesService()
                .addToFavorites(userToken, widget.productId);
          }

          // Toggle the favorite state
          setState(() {
            isFavorite = !isFavorite;
          });

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: primary,
              content: Text(isFavorite
                  ? 'Product added to favorites'
                  : 'Product removed from favorites'),
            ),
          );
        } catch (e) {
          print('Error updating favorites: $e');
          // Handle the error as needed
        }
      },
      child: Material(
        elevation: 3.0,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: isFavorite
                ? const Color.fromARGB(255, 255, 255, 255)
                : Colors.white,
            border: Border.all(color: primary),
          ),
          child: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border_outlined,
            color: primary,
          ),
        ),
      ),
    );
  }
}
