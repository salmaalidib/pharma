import 'dart:convert';
import 'package:http/http.dart' as http;

import '../Constants/Url.dart';

class deleteFromCartService {
  final baseUrl = UrlApp.baseUrl;

  Future<void> deleteFromCart(String token, String productId) async {
    final response =
        await http.post(Uri.parse('$baseUrl/deleteFromCart'),
         headers: {
      
      'Authorization': 'Bearer $token'
    }, body: {
      'id': productId,
    });

    if (response.statusCode != 200) {
      throw Exception('Failed to delete from cart');
    }
  }
}
