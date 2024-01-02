import 'package:pharma/Models/productModel.dart';

class Order {
  int id;
  String status;
  int userId;
  DateTime createdAt;
  DateTime updatedAt;
  List<productModel> products;

  Order({
    required this.id,
    required this.status,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    required this.products,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    List<productModel> products = [];
    if (json['products'] != null) {
      for (var productData in json['products']) {
        products.add(productModel.fromJson(productData));
      }
    }

    return Order(
      id: json['id'],
      status: json['status'],
      userId: json['user_id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      products: products,
    );
  }
}

List<Order> parseOrders(dynamic json) {
  List<Order> orders = [];
  if (json['order'] != null) {
    for (var orderData in json['order']) {
      orders.add(Order.fromJson(orderData));
    }
  }
  return orders;
}
