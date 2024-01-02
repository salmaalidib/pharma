// import 'package:flutter/material.dart';
// import 'package:pharma/Models/orderMod.dart';
// import 'package:pharma/Provider/AuthProvider/Database/db_provider.dart';
// import 'package:pharma/Screens/Widget/details.dart';
// import 'package:pharma/Services/shopServ.dart';
// import 'package:provider/provider.dart';
// import 'dart:convert';

// import 'package:pharma/Models/orderMod.dart';
// import 'package:http/http.dart' as http;
// import 'package:pharma/Constants/Url.dart';

// class OrderScreen extends StatefulWidget {
//   const OrderScreen({Key? key}) : super(key: key);

//   @override
//   State<OrderScreen> createState() => _OrderScreenState();
// }

// class _OrderScreenState extends State<OrderScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Orders'),
//       ),
// body: Consumer<DatabaseProvider>(
//   builder: (context, databaseProvider, _) {
//     return FutureBuilder<List<Order>>(
//       future: _getOrders(context),
//       builder: (context, snapshot) {
//     if (snapshot.connectionState == ConnectionState.done ||
//         snapshot.connectionState == ConnectionState.active) {
//       if (snapshot.hasError) {
//         return Text('Error: ${snapshot.error}');
//       } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//         return Text('No orders available.');
//       } else {
//         // Display the orders using ListView.builder
//         return ListView.builder(
//           itemCount: snapshot.data!.length,
//           itemBuilder: (context, index) {
//             return ListTile(
//               title: Text('Order ID: ${snapshot.data![index].id}'),
//               subtitle: Text('Status: ${snapshot.data![index].status}'),
//               onTap: () {
//                 // Navigate to a detailed order view
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => OrderDetailsScreen(
//                       order: snapshot.data![index],
//                     ),
//                   ),
//                 );
//               },
//             );
//           },
//         );
//       }
//     } else {
//       return CircularProgressIndicator();
//     }
//   },
// );

//    } ));
//   }

//   Future<String> _getUserToken() async {
//     return await Provider.of<DatabaseProvider>(context).getToken();
//   }
// Future<List<Order>> _getOrders(BuildContext context) async {
//   final userToken = await _getUserToken();
//   int retryCount = 3;
//   int delayInSeconds = 2;

//   while (retryCount > 0) {
//     try {
//       print('Fetching orders with token: $userToken (Attempt ${4 - retryCount})');
//       final List<Order> orders = await getOrders(userToken);
//       print('Orders fetched successfully: $orders');
//       return orders;
//     } catch (e) {
//       print('Error fetching orders: $e');
//       if (e.toString().contains('Too Many Requests')) {
//         // Exponential backoff
//         await Future.delayed(Duration(seconds: delayInSeconds));
//         delayInSeconds *= 2;
//         retryCount--;
//       } else {
//         throw Exception('Failed to fetch orders');
//       }
//     }
//   }

//   throw Exception('Failed to fetch orders after multiple retries');
// }


// }


