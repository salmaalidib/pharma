import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pharma/Constants/Url.dart';
import 'package:pharma/Models/CartMod.dart';
import 'package:pharma/Provider/AuthProvider/Database/db_provider.dart';
import 'package:pharma/Screens/EmptyCartScreen.dart';
import 'package:pharma/Services/addCartService.dart';
import 'package:pharma/Services/deleFromCartSer.dart';
import 'package:http/http.dart' as http;
import 'package:pharma/Services/getCart.dart';
import 'package:pharma/Services/orderService.dart';
import 'package:pharma/Styles/Colors.dart';
import 'package:provider/provider.dart';

class MyCart extends StatefulWidget {
  MyCart({Key? key}) : super(key: key);

  static const routeName = '/cart';

  @override
  _MyCartState createState() => _MyCartState();
}

class _MyCartState extends State<MyCart> {
  late List<CartProduct> cartProducts = [];
  late Map<String, int> quantities;
  late int total = 0;

  @override
  void initState() {
    super.initState();
    _initializeCart();
  }

  Widget build(BuildContext context) {
    if (cartProducts.isEmpty) {
      return EmptyCartScreen();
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
                    'YOUR CART',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 40),
            Column(
              children: [
                for (int i = 0; i < cartProducts.length; i++)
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
                                  "http://10.0.2.2:8000/storage/${cartProducts[i].imagePath}",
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
                                cartProducts[i].commercialName,
                                style: TextStyle(
                                  color: primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text('${cartProducts[i].price}'),
                            ],
                          ),
                        ),
                        Spacer(),

                        Padding(
                          padding: const EdgeInsets.only(right: 16.0),
                          child: Row(
                            children: [
                              IconButton(
                                icon: Icon(CupertinoIcons.minus),
                                onPressed: () {
                                  _updateQuantity(
                                      cartProducts[i].id.toString(), -1);
                                },
                              ),
                              Text(
                                quantities[cartProducts[i].id.toString()]
                                        ?.toString() ??
                                    '  0  ',
                              ),
                              IconButton(
                                icon: Icon(CupertinoIcons.plus),
                                onPressed: () {
                                  _updateQuantity(cartProducts[i].id.toString(),
                                      1); // for plus button
                                },
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              IconButton(
                                icon: Icon(Icons.delete),
                                onPressed: () {
                                  _deleteProductFromCart(
                                      cartProducts[i].id.toString());
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 8),
                        // Container(
                        //   width: 40,
                        //   child: TextField(
                        //     keyboardType: TextInputType.number,
                        //     textAlign: TextAlign.center,
                        //      onSubmitted: (value) {
                        //       _updateQuantity(cartProducts[i].id , int.parse(value));
                        //     },
                        //   ),
                        // ),
                      ],
                    ),
                  ),
              ],
            ),
            SizedBox(height: 20),
            Container(
              height: 30,
              width: 270,
              margin: EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Color.fromARGB(255, 253, 251, 251),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 45,
                  ),
                  Text(
                    'Total:',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 20),
                  ),
                  SizedBox(
                    width: 70,
                  ),
                  Text(
                    '${total.toString()} S.P',
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            ElevatedButton(
              onPressed: () {
                _placeOrder();
              },
              style: ElevatedButton.styleFrom(
                primary: primary, // Change the button color
                onPrimary: Colors.white, // Change the text color
                padding: EdgeInsets.symmetric(
                    horizontal: 40, vertical: 10), // Change padding
                textStyle: TextStyle(fontSize: 18), // Change text size
              ),
              child: Text('Order Now'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _initializeCart() async {
    try {
      await _refreshCart();
    } catch (e) {
      print('Error initializing cart: $e');
    }
  }

  Future<CartResponse> _getCart(BuildContext context) async {
    String token =
        await Provider.of<DatabaseProvider>(context, listen: false).getToken();
    try {
      CartResponse cartResponse = await GetCartService().getFromCart(token);
      print('Cart Response: $cartResponse');
      return cartResponse;
    } catch (e) {
      print('Error getting cart: $e');
      throw Exception('Failed to get cart contents');
    }
  }

  void _updateQuantity(String productId, int delta) async {
    try {
      setState(() {
        if (quantities.containsKey(productId)) {
          quantities[productId] = (quantities[productId] ?? 0) + delta;

          if (quantities[productId]! < 0) {
            quantities[productId] = 0;
          }
        } else {
          quantities[productId] = delta > 0 ? delta : 0;
        }

        total = _calculateTotal();
      });

      // to update the quantity
      String userToken =
          await Provider.of<DatabaseProvider>(context, listen: false)
              .getToken();
      await addCartService()
          .addToCart(userToken, productId, quantities[productId]!);
    } catch (e) {
      print('Error updating quantity: $e');

      setState(() {
        quantities[productId] = quantities[productId]! - delta;
        total = _calculateTotal();
      });

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: const Color.fromARGB(255, 228, 142, 136),
        content: Text('Failed to update quantity. Please try again.'),
      ));
    }
  }

  int _calculateTotal() {
    int calculatedTotal = 0;
    for (var entry in quantities.entries) {
      String productId = entry.key;
      int quantity = entry.value;
      CartProduct product =
          cartProducts.firstWhere((p) => p.id.toString() == productId);
      calculatedTotal += product.price * quantity;
    }
    return calculatedTotal;
  }

  Future<void> _deleteProductFromCart(String productId) async {
    try {
      final baseUrl = UrlApp.baseUrl;
      String userToken =
          await Provider.of<DatabaseProvider>(context, listen: false)
              .getToken();
      final response = await http.post(
        Uri.parse('$baseUrl/deleteFromCart'),
        headers: {'Authorization': 'Bearer $userToken'},
        body: {'id': productId},
      );

      if (response.statusCode == 200) {
        _updateUIAfterDeletion(productId);
      } else {
        print(
            'Failed to delete product. Status Code: ${response.statusCode}, Body: ${response.body}');
        throw Exception('Failed to delete the product from cart');
      }
    } catch (e) {
      print('Error deleting product from cart: $e');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content:
              Text('Failed to delete the product from cart. Please try again.'),
        ),
      );
    }
  }

  void _updateUIAfterDeletion(String productId) {
    setState(() {
      cartProducts.removeWhere((product) => product.id.toString() == productId);
      quantities.remove(productId);
      total = _calculateTotal();
    });

    // Show a snackbar with a success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: primary,
        content: Text('Product deleted from cart successfully!'),
      ),
    );
  }

  Future<void> _refreshCart() async {
    try {
      CartResponse cartResponse = await _getCart(context);
      setState(() {
        cartProducts = cartResponse.productsInCart;
        quantities = Map.from(cartResponse.quantities);
        total = cartResponse.total;
      });
    } catch (e) {
      print('Error refreshing cart: $e');
      throw Exception('Failed to refresh cart');
    }
  }

  Future<void> _clearCart() async {
    setState(() {
      cartProducts = [];
      quantities = {};
      total = 0;
    });
  }

  Future<void> _placeOrder() async {
    try {
      String userToken =
          await Provider.of<DatabaseProvider>(context, listen: false)
              .getToken();
      await OrderService().placeOrder(userToken);

      await _clearCart();

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: primary,
        content: Text('Done successfully!'),
      ));
    } catch (e) {
      print('Error placing order: $e');
      // Print the response if available
      if (e is http.Response) {
        print('Response: ${e.body}');
      }
      // Handle the error, show a snackbar, etc.
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.red,
        content: Text('We dont have enough quantities '),
      ));
    }
  }
}
