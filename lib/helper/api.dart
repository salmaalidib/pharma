import 'dart:convert';


import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pharma/Provider/AuthProvider/Database/db_provider.dart';
import 'package:provider/provider.dart';

class Api {
  Future<dynamic> get({required String url, }) async {
    Map<String, String> headers = {};
     
    
    http.Response response = await http.get(Uri.parse(url));
    
    print(response.statusCode);
    if (response.statusCode == 200 || response.statusCode == 201) {
      print(response.body);
      var jsonRespons = jsonDecode(response.body);
      return jsonRespons[0];
    } else {
      throw Exception(
          'there is problem with status code ${response.statusCode}');
    }
  }

  Future<dynamic> post(
      {required String url,
      @required dynamic body,
      @required String? token}) async {
    Map<String, String> headers = {};

    if (token != null) {
      headers.addAll({ 'Content-Type': 'application/json','Authorization': 'Bearer $token',"Connection": "Keep-Alive",});
    }
    http.Response response =
        await http.post(Uri.parse(url), body: body, headers: headers);
    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      return data;
    } else {
      throw Exception(
          'there is a problem with status code ${response.statusCode} with body ${jsonDecode(response.body)}');
    }
  }
}
