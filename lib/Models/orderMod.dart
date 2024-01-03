import 'package:pharma/Models/productModel.dart';

class Order {
  final int id;
  final String status;
  final int userId;
  final String createdAt;
  final String updatedAt;
  final List<productModel>? products;
  

  Order({
    required this.id,
    required this.status,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    required this.products,
    
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    List<productModel> productsList = [];
    if (json['products'] != null) {
      productsList = List<productModel>.from(json['products'].map((product) => productModel.fromJson(product)));
    }

  

    return Order(
      id: json['id'],
      status: json['status'],
      userId: json['user_id'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      products: productsList,
     
    );
  }
}
class OrdResponse {
  final List<Order> order;
  final Map<String, int> total_price ;
  

  OrdResponse({required this.order,required this.total_price} );

  factory OrdResponse.fromJson(Map<String, dynamic> json) {
    final List<dynamic> productsJson = json['order'];
    final List<Order> order =
        productsJson.map((product) => Order.fromJson(product)).toList();

    final Map<String, int> total = Map.from(json['total_price']);

    return OrdResponse(
     order:order,
     total_price:total,
    );
  }
}

