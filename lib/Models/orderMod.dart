import 'dart:convert';

class Orders {
    final List<Order> order;
    final List<int> totalPrice;

    Orders({
        required this.order,
        required this.totalPrice,
    });

    factory Orders.fromRawJson(String str) => Orders.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Orders.fromJson(Map<String, dynamic> json) => Orders(
        order: List<Order>.from(json["order"].map((x) => Order.fromJson(x))),
        totalPrice: List<int>.from(json["total price"].map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "order": List<dynamic>.from(order.map((x) => x.toJson())),
        "total price": List<dynamic>.from(totalPrice.map((x) => x)),
    };
}

class Order {
    final int id;
    final String status;
    final int userId;
    final DateTime createdAt;
    final DateTime updatedAt;
    final List<Product> products;

    Order({
        required this.id,
        required this.status,
        required this.userId,
        required this.createdAt,
        required this.updatedAt,
        required this.products,
    });

    factory Order.fromRawJson(String str) => Order.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Order.fromJson(Map<String, dynamic> json) => Order(
        id: json["id"],
        status: json["status"],
        userId: json["user_id"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        products: List<Product>.from(json["products"].map((x) => Product.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "status": status,
        "user_id": userId,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "products": List<dynamic>.from(products.map((x) => x.toJson())),
    };
}

class Product {
    final int id;
    final String scientificName;
    final String commercialName;
    final String category;
    final String company;
    final int quantity;
    final DateTime date;
    final int price;
    final String imagePath;
    final DateTime createdAt;
    final DateTime updatedAt;
    final Pivot pivot;

    Product({
        required this.id,
        required this.scientificName,
        required this.commercialName,
        required this.category,
        required this.company,
        required this.quantity,
        required this.date,
        required this.price,
        required this.imagePath,
        required this.createdAt,
        required this.updatedAt,
        required this.pivot,
    });

    factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        scientificName: json["scientific_name"],
        commercialName: json["commercial_name"],
        category: json["category"],
        company: json["company"],
        quantity: json["quantity"],
        date: DateTime.parse(json["date"]),
        price: json["price"],
        imagePath: json["image_path"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        pivot: Pivot.fromJson(json["pivot"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "scientific_name": scientificName,
        "commercial_name": commercialName,
        "category": category,
        "company": company,
        "quantity": quantity,
        "date": "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
        "price": price,
        "image_path": imagePath,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "pivot": pivot.toJson(),
    };
}

class Pivot {
    final int orderId;
    final int productId;
    final int quantity;

    Pivot({
        required this.orderId,
        required this.productId,
        required this.quantity,
    });

    factory Pivot.fromRawJson(String str) => Pivot.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Pivot.fromJson(Map<String, dynamic> json) => Pivot(
        orderId: json["order_id"],
        productId: json["product_id"],
        quantity: json["quantity"],
    );

    Map<String, dynamic> toJson() => {
        "order_id": orderId,
        "product_id": productId,
        "quantity": quantity,
    };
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
