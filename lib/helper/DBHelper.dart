// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:pharma/Models/CartMod.dart';
// import 'package:pharma/Provider/AuthProvider/Database/db_provider.dart';
// import 'package:pharma/Services/getCart.dart';
// import 'package:provider/provider.dart';

// class MyCart extends StatefulWidget {
//   MyCart({Key? key}) : super(key: key);

//   static const routeName = '/cart';

//   @override
//   _MyCartState createState() => _MyCartState();
// }

// class _MyCartState extends State<MyCart> {
//   late List<CartProduct> cartProducts;
//   late Map<String, int> quantities;
//   late int total;

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Padding(
//         padding: EdgeInsets.only(top: 40, left: 20, right: 20),
//         child: Column(
//           children: [
//             Container(
//               margin: EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: primary,
//                 borderRadius: BorderRadius.circular(30),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Color.fromARGB(255, 195, 188, 188),
//                     blurRadius: 4,
//                     spreadRadius: 2,
//                   )
//                 ],
//               ),
//               child: Align(
//                 child: Padding(
//                   padding: const EdgeInsets.only(top: 8, bottom: 8),
//                   child: Text(
//                     'My Cart',
//                     style: TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: 40),
//             Column(
//               children: [
//                 for (int i = 0; i < cartProducts.length; i++)
//                   Container(
//                     margin: EdgeInsets.symmetric(vertical: 5),
//                     height: 110,
//                     width: MediaQuery.of(context).size.width,
//                     decoration: BoxDecoration(
//                       color: babyPink,
//                       borderRadius: BorderRadius.circular(40),
//                     ),
//                     child: Row(
//                       children: [
//                         Container(
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(100),
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.all(20.0),
//                             child: Image.network(
//                               "http://10.0.2.2:8000/storage/${cartProducts[i].imagePath}",
//                             ),
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.only(top: 30.0),
//                           child: Column(
//                             children: [
//                               Text(
//                                 cartProducts[i].commercialName,
//                                 style: TextStyle(
//                                   color: primary,
//                                   fontWeight: FontWeight.w700,
//                                 ),
//                               ),
//                               SizedBox(height: 5),
//                               Text('\$${cartProducts[i].price}'),
//                             ],
//                           ),
//                         ),
//                         Spacer(),
//                         Padding(
//                           padding: const EdgeInsets.only(right: 16.0),
//                           child: Row(
//                             children: [
//                               IconButton(
//                                 icon: Icon(CupertinoIcons.minus),
//                                 onPressed: () {
//                                   _updateQuantity(cartProducts[i].id as String, -1);
//                                 },
//                               ),
//                               Text(
//                                 quantities[cartProducts[i].id.toString()]?.toString() ?? '0',
//                               ),
//                               IconButton(
//                                 icon: Icon(CupertinoIcons.plus),
//                                 onPressed: () {
//                                   _updateQuantity(cartProducts[i].id as String, 1);
//                                 },
//                               ),
//                             ],
//                           ),
//                         ),
//                         SizedBox(width: 8),
//                         Container(
//                           width: 40,
//                           child: TextField(
//                             keyboardType: TextInputType.number,
//                             textAlign: TextAlign.center,
//                             onChanged: (value) {
//                               _updateQuantity(cartProducts[i].id as String, int.parse(value));
//                             },
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//               ],
//             ),
//             SizedBox(height: 20),
//             Text('Total: \$${total.toString()}'), // Display total
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   void initState() {
//     super.initState();
//     _initializeCart();
//   }

//   Future<void> _initializeCart() async {
//     CartResponse cartResponse = await _getCart(context);
//     cartProducts = cartResponse.productsInCart;
//     quantities = Map.from(cartResponse.quantities);
//     total = cartResponse.total;
//   }

//   Future<CartResponse> _getCart(BuildContext context) async {
//     // Get the token from DatabaseProvider
//     String token = await Provider.of<DatabaseProvider>(context, listen: false).getToken();

//     // Fetch cart using the token
//     return GetCartService().getFromCart(token);
//   }

//   void _updateQuantity(String productId, int delta) {
//     setState(() {
//       if (quantities.containsKey(productId)) {
//         quantities[productId] = (quantities[productId] ?? 0) + delta;
//         // Ensure the quantity doesn't go below zero
//         if (quantities[productId]! < 0) {
//           quantities[productId] = 0;
//         }
//       } else {
//         quantities[productId] = delta > 0 ? delta : 0;
//       }
//       // Update the total based on the updated quantities
//       total = _calculateTotal();
//     });
//   }

//   int _calculateTotal() {
//     int calculatedTotal = 0;
//     for (var entry in quantities.entries) {
//       String productId = entry.key;
//       int quantity = entry.value;
//       CartProduct product = cartProducts.firstWhere((p) => p.id.toString() == productId);
//       calculatedTotal += product.price * quantity;
//     }
//     return calculatedTotal;
//   }
// }
