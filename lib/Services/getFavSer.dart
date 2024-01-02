import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pharma/Models/favoriteMod.dart';

import 'package:pharma/constants/url.dart';

class FavoriteService {
  final baseUrl = UrlApp.baseUrl;

  Future<List<FavoriteModel>> getFavorites(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/favorites'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
        
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = json.decode(response.body)['favorites'];
      return jsonData.map((item) => FavoriteModel.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load favorites');
    }
  }
}
