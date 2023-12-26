import 'dart:convert';

class productModel {
  final int id;
  final String scientificName;
  final String commercialName;
  final String category;
  final String company;
  final int quantity;
  // final DateTime date;
  final String date;
  final int price;
  final String image;
  final DateTime createdAt;
  final DateTime updatedAt;

  productModel({
    required this.image,
    required this.id,
    required this.scientificName,
    required this.commercialName,
    required this.category,
    required this.company,
    required this.quantity,
    required this.date,
    required this.price,
    required this.createdAt,
    required this.updatedAt,
  });

  factory productModel.fromRawJson(String str) =>
      productModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory productModel.fromJson(Map<String, dynamic> json) => productModel(
        id: json["id"],
        scientificName: json["scientific_name"],
        commercialName: json["commercial_name"],
        category: json["category"],
        company: json["company"],
        quantity: json["quantity"],
        // date: DateTime.parse(json["date"]),
        date: json["date"],
        price: json["price"],
        image: json["image_path"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "scientific_name": scientificName,
        "commercial_name": commercialName,
        "category": category,
        "company": company,
        "quantity": quantity,
        "image_path": image,
        // "date":
        //     "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
        "date": date,
        "price": price,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
