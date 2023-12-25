import 'dart:convert';

import 'package:http/http.dart';
import 'package:pharma/Models/productModel.dart';
import 'package:http/http.dart ' as http;
import 'package:pharma/Constants/Url.dart';
import 'package:pharma/helper/api.dart';

class AllProductsService {
  final requestBaseUrl = UrlApp.baseUrl;
  Future<List<productModel>> getProducts() async {
    List<dynamic> data = await Api().get(url: '$requestBaseUrl/products');

    List<productModel> productsList = [];
    try {
      for (int i = 0; i < data.length; i++) {
        print('Data length: ${data.length}');

        productsList.add(productModel.fromJson(data[i]));
        print('object');
      }
      print('salmaa');
      print(productsList.first);
      return productsList;
    } catch (e) {
      print('Error converting JSON to productModel: $e');
    }
      return productsList;
  }
}
