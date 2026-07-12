import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pharma/Models/favoriteMod.dart';
import 'package:pharma/Screens/EmptyFav.dart';
import 'package:pharma/Services/deletfavSer.dart';
import 'package:pharma/Services/getFavSer.dart';
import 'package:pharma/Styles/Colors.dart';
import 'package:pharma/Provider/AuthProvider/Database/db_provider.dart'; // Import the DatabaseProvider

class Favorite extends StatefulWidget {
  Favorite({super.key});

  @override
  State<Favorite> createState() => _FavoritState();
}

class _FavoritState extends State<Favorite> {
  late String userToken; // Add this variable to store the user token
  late List<FavoriteModel> favorites = [];

  @override
  void initState() {
    super.initState();
    // Fetch favorites when the widget initializes
    fetchFavorites();
  }

  Future<void> fetchFavorites() async {
    try {
      final databaseProvider =
          DatabaseProvider(); // Initialize DatabaseProvider
      userToken = await databaseProvider.getToken(); // Get user token
      final favoriteService = FavoriteService();
      final fetchedFavorites = await favoriteService.getFavorites(userToken);
      setState(() {
        favorites = fetchedFavorites;
      });
    } catch (e) {
      print('Error fetching favorites: $e');
    }
  }

  Future<void> removeFromFavoritesFunction(int productId) async {
    try {
      final removeFromFavoritesService = RemoveFromFavoritesService();
      await removeFromFavoritesService.removeFromFavorites(
          userToken, productId.toString());
      // Optionally, you can refresh the favorites after removing one
      await fetchFavorites();
    } catch (e) {
      print('Error removing from favorites: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (favorites.isEmpty) {
      return EmptyFav();
    }
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(top: 40, left: 20, right: 20),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: primary,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Color.fromARGB(255, 195, 188, 188),
                    blurRadius: 4,
                    spreadRadius: 2,
                  )
                ],
              ),
              child: Align(
                child: Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 8),
                  child: Text(
                    'YOUR FAVORITES',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 40,
            ),
            Column(
              children: [
                for (int i = 0; i < favorites.length; i++)
                  Container(
                    height: 100,
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width,
                    ),
                    margin: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: Color.fromARGB(255, 253, 251, 251),
                      boxShadow: [
                        BoxShadow(
                          color: primary,
                          blurRadius: 3,
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: CachedNetworkImage(
                              imageUrl:
                                  "http://10.0.2.2:8000/storage/${favorites[i].imagePath}",
                              placeholder: (context, url) =>
                                  CircularProgressIndicator(),
                              errorWidget: (context, url, error) =>
                                  Icon(Icons.error),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 30.0),
                          child: Column(
                            children: [
                              Text(
                                favorites[i].commercialName,
                                style: TextStyle(
                                  color: primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Text(favorites[i].price.toString()),
                            ],
                          ),
                        ),
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(right: 16.0),
                          child: Container(
                            height: 25,
                            width: 70,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: InkWell(
                              onTap: () async {
                                // Call the function to remove from favorites
                                await removeFromFavoritesFunction(
                                    favorites[i].id);

                                // Optionally, you can refresh the favorites after removing one
                                await fetchFavorites();
                              },
                              child: Icon(
                                Icons.favorite,
                                color: primary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
