import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pharma/Constants/Url.dart';

class OrderService {
  final baseUrl = UrlApp.baseUrl;

  Future<void> placeOrder(String token) async {
    final response = await http.post(
      Uri.parse('$baseUrl/checkout'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to place order');
    }
  }
}