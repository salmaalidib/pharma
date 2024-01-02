import 'dart:convert';
import 'package:http/http.dart' as http;

import '../Constants/Url.dart';

class AddToFavoritesService {
  final baseUrl = UrlApp.baseUrl;

  Future<void> addToFavorites(String token, String productId) async {
    // try {
      final response = await http.post(
        Uri.parse('$baseUrl/addToFavorite'),
        headers: {'Authorization': 'Bearer $token'},
        body: {'id': productId}
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to add to favorites');
      }
    // } catch (e) {
    //   throw Exception('Failed to add to favorites: $e');
    // }
  }
}
