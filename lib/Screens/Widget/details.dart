// import 'package:flutter/material.dart';
// import 'package:pharma/Models/orderMod.dart';

// class OrderDetailsScreen extends StatelessWidget {
//   final Order order;

//   const OrderDetailsScreen({Key? key, required this.order}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Order Details'),
//       ),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           ListTile(
//             title: Text('Order ID: ${order.id}'),
//             subtitle: Text('Status: ${order.status}'),
//           ),
//           Divider(),
//           Text('Products:'),
//           Expanded(
//             child: ListView.builder(
//               itemCount: order.products.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(order.products[index].commercialName),
//                   subtitle: Text('Price: ${order.products[index].price}'),
//                   trailing: Text('Quantity: ${order.products[index].quantity}'),
//                 );
//               },
//             ),
//           ),
//           Divider(),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Text('Total Price: ${order.products.fold<int>(0, (sum, p) => sum + (p.price * p.quantity))}'),
//           ),
//         ],
//       ),
//     );
//   }
// }
