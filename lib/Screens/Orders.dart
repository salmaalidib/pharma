import 'dart:async';
import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pharma/Constants/Url.dart';
import 'package:pharma/Models/orderMod.dart';
import 'package:pharma/Provider/AuthProvider/Database/db_provider.dart';
import 'package:pharma/Screens/Widget/details.dart';
import 'package:pharma/Services/deletfavSer.dart';
import 'package:pharma/Styles/Colors.dart';
import 'package:http/http.dart' as http;

class OrderScreen extends StatefulWidget {
  OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreen();
}

class _OrderScreen extends State<OrderScreen> {
  List<Order> orders = [];
  Map<int, String> totalPrices = {};
  late String userToken;
  var iconsList = [
    'assets/icons/Tablets&Capsules.png',
    'assets/icons/Liquids.png',
    'assets/icons/Topical_preparation.png',
    'assets/icons/Injections.png',
  ];

  @override
  void initState() {
    super.initState();
    // Call the function to fetch orders when the widget is created
    fetchOrders();
    OrderStatusStream.statusStream.listen((status) {
      // Handle status change here
      print('Received status update: $status');
      // You can update the UI accordingly
      fetchOrders(); // For example, refresh the orders
    });
  }
  String getImagePath(String status) {
    switch (status) {
      case 'ordered':
        return 'assets/icons/order-02.png';
      case 'sending':
        return 'assets/icons/order-01.png';
      case 'received':
        return 'assets/icons/order-03.png';
      default:
        return 'assets/logoo.jpg'; // Default image path if status is unknown
    }
  }

  Future<void> fetchOrders() async {
    try {
      final databaseProvider = DatabaseProvider();
      userToken = await databaseProvider.getToken();
      final baseUrl = UrlApp.baseUrl;

      final response = await http.get(
        Uri.parse('$baseUrl/userOrders'),
        headers: {
          'Authorization': 'Bearer $userToken',
        },
      );

      print('Response status code: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse.containsKey('order') &&
            jsonResponse['order'] is List) {
          final List<dynamic> ordersData = jsonResponse['order'];
          final List<int> totalPricesList =
              List<int>.from(jsonResponse['total_price']);

          setState(() {
            orders = ordersData
                .map((orderJson) => Order.fromJson(orderJson))
                .toList();
            totalPrices = Map.fromIterable(orders,
                key: (order) => order.id,
                value: (order) {
                  // Assuming each order id corresponds to an index in totalPricesList
                  return totalPricesList[orders.indexOf(order)].toString();
                });

            print('Orders: $orders');
            print('Total Prices: $totalPrices');
          });
        } else {
          print(
              'Invalid or missing "order" key or not a List in the JSON response:');
          print(jsonResponse);
        }
      } else {
        print('Failed to load orders. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(top: 40, left: 20, right: 20),
        child: Column(
          children: [
            InkWell(
              onTap: () {
                print('totalPrices: $totalPrices');
                print('orders: $orders');
              },
              child: Container(
                margin: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: primary,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                        color: Color.fromARGB(255, 195, 188, 188),
                        blurRadius: 4,
                        spreadRadius: 2)
                  ],
                ),
                child: Align(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 8),
                    child: Text(
                      'YOUR ORDERS',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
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
                if (orders?.isNotEmpty == true)
                  for (int i = 0; i < orders!.length; i++)
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                OrderDetailsScreen(order: orders[i]),
                          ),
                        );
                      },
                      child: Container(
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
                                  borderRadius: BorderRadius.circular(100)),
                              child: Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Image.asset(  getImagePath(orders[i].status),)
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 30.0),
                              child: Column(
                                children: [
                                  Text(
                                    '${orders[i].id}',
                                    style: TextStyle(
                                        color: primary,
                                        fontWeight: FontWeight.w700),
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  StreamBuilder<String>(
                                    stream: OrderStatusStream.statusStream,
                                    builder: (context, snapshot) {
                                      // Check if snapshot has data and matches the order id
                                      if (snapshot.hasData &&
                                          orders[i].id == snapshot.data) {
                                        return Text('Status: ${snapshot.data}');
                                      } else {
                                        return Text(
                                            'Status: ${orders[i].status}');
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                else
                  Text('empty')
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class OrderStatusStream {
  static final _statusController = StreamController<String>.broadcast();

  static Stream<String> get statusStream => _statusController.stream;

  static void updateStatus(String status) {
    _statusController.add(status);
  }

  static void dispose() {
    _statusController.close();
  }
}
