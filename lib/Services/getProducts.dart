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
    for (int i = 0; i < data.length; i++) {
      productsList.add(productModel.fromJson(data[i]));
    }
    return productsList;
  }
}
