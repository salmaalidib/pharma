import 'dart:convert';
import 'package:http/http.dart' as http;

import '../Constants/Url.dart';

class addCartService {
  final baseUrl = UrlApp.baseUrl;

  

  Future<void> addToCart(String token, String productId, int quantity) async {
    final response = await http.post(
      Uri.parse('$baseUrl/addToCart'),
      headers: {'Authorization': 'Bearer $token'},
      body: {'id': productId, 'quantity': quantity.toString()},
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to add to cart');
    }
  }



}
