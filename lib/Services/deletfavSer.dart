import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pharma/Constants/Url.dart';

class RemoveFromFavoritesService {
  final baseUrl = UrlApp.baseUrl;

  Future<void> removeFromFavorites(String userToken, String productId) async {
    final url = Uri.parse('$baseUrl/deleteFromFavorite');

    try {
      final response = await http.post(url, headers: {
        'Authorization': 'Bearer $userToken',
      }, body: {
        'id': productId
      });

      if (response.statusCode == 200) {
        print('Product removed from favorites successfully');
      } else {
        throw Exception('Failed to remove product from favorites');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
