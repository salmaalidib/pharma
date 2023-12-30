import 'package:flutter/material.dart';

class CartProduct {
  final int id;
  final String scientificName;
  final String commercialName;
  final String category;
  final String company;
  final int quantity;
  final String date;
  final int price;
  final String imagePath;
 
  CartProduct({
    required this.id,
    required this.scientificName,
    required this.commercialName,
    required this.category,
    required this.company,
    required this.quantity,
    required this.date,
    required this.price,
    required this.imagePath,
    
  });

  factory CartProduct.fromJson(Map<String, dynamic> json) {
    return CartProduct(
      id: json['id'],
      scientificName: json['scientific_name'],
      commercialName: json['commercial_name'],
      category: json['category'],
      company: json['company'],
      quantity: json['quantity'],
      date: json['date'],
      price: json['price'],
      imagePath: json['image_path'],
      
    );
  }
}

class CartResponse {
  final List<CartProduct> productsInCart;
  final Map<String, int> quantities;
  final int total;

  CartResponse({
    required this.productsInCart,
    required this.quantities,
    required this.total,
  });

  factory CartResponse.fromJson(Map<String, dynamic> json) {
    final List<dynamic> productsJson = json['products_in_cart'];
    final List<CartProduct> productsInCart =
        productsJson.map((product) => CartProduct.fromJson(product)).toList();

    final Map<String, int> quantities = Map.from(json['quantities']);

    return CartResponse(
      productsInCart: productsInCart,
      quantities: quantities,
      total: json['total'],
    );
  }
}
