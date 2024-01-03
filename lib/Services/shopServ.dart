// import 'dart:convert';

// import 'package:pharma/Models/orderMod.dart';
// import 'package:http/http.dart' as http;
// import 'package:pharma/Constants/Url.dart';

// Future <List<Order>> getOrders(String token) async {
//   final baseUrl = UrlApp.baseUrl;
//    Order ? orders;
//   try {
    
//     final response = await http.get(
//       Uri.parse('$baseUrl/userOrders'),
//       headers: {'Authorization': 'Bearer $token'},
//     );
//    final responsedecode=json.decode(response.body);
//    orders =Order(order:responsedecode["orders"],totalPrice:responsedecode["total price"]);
//     if (response.statusCode == 200) {
//       // Parse the response and return the list of orders
//     //  return parseOrders(json.decode(response.body));
    
//     return orders!.oOrderrder;
//     } else {
//       throw Exception('Failed to fetch orders');
//     }
//   } catch (e) {
//     print('Error fetching orders: $e '+"\n"+"Order Total price ${orders!.totalPrice}"+"\n"+"List of order: ${orders!.order}");
//     throw Exception('Failed to fetch orders');
//   }
// }
