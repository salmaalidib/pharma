import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pharma/Models/CartMod.dart';

import '../Constants/Url.dart';

class GetCartService {
  final baseUrl = UrlApp.baseUrl;

  Future<CartResponse> getFromCart(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/cart'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
        "Connection": "Keep-Alive",
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> responseData = json.decode(response.body);
      return CartResponse.fromJson(responseData);
    } else {
      throw Exception('Failed to get cart contents');
    }
  }
}
