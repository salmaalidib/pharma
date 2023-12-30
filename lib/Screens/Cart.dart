import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pharma/Models/CartMod.dart';
import 'package:pharma/Provider/AuthProvider/Database/db_provider.dart';
import 'package:pharma/Services/getCart.dart';
import 'package:pharma/Styles/Colors.dart';
import 'package:provider/provider.dart';

class MyCart extends StatelessWidget {
  MyCart({Key? key}) : super(key: key);

  static const routeName = '/cart';

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<CartResponse>(
      future: _getCart(context),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator(); // Loading indicator while fetching data
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else if (!snapshot.hasData ||
            snapshot.data!.productsInCart.isEmpty) {
          return Text('No items in the cart.');
        } else {
          CartResponse cartResponse = snapshot.data!;
          List<CartProduct> cartProducts = cartResponse.productsInCart;
          Map<String, int> quantities = cartResponse.quantities;
          int total = cartResponse.total;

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
                          'My Cart',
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
                          margin: EdgeInsets.symmetric(vertical: 5),
                          height: 110,
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            color: babyPink,
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: Image.network(
                                    "http://10.0.2.2:8000/storage/${cartProducts[i].imagePath}" ,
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
                                    Text('\$${cartProducts[i].price}'),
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
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Icon(CupertinoIcons.minus),
                                      Text(
                                        quantities[cartProducts[i].id.toString()]?.toString() ?? '0',
                                      ),
                                      Icon(CupertinoIcons.plus),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                    ],
                  ),
                  SizedBox(height: 20),
                  Text('Total: \$${total.toString()}'), // Display total
                ],
              ),
            ),
          );
        }
      },
    );
  }
   Future<CartResponse> _getCart(BuildContext context) async {
    // Get the token from DatabaseProvider
    String token = await Provider.of<DatabaseProvider>(context, listen: false).getToken();

    // Fetch cart using the token
    return GetCartService().getFromCart(token);
  }
}




