import 'dart:convert';

import 'package:pharma/Constants/Url.dart';
import 'package:pharma/Models/productModel.dart';
import 'package:http/http.dart' as http;
import 'package:pharma/helper/api.dart';

class CategoriesService {
  final requestBaseUrl = UrlApp.baseUrl;
  Future<List<productModel>> getCategories(
      {required String categoryName}) async {
   List<dynamic> data= await Api().get(url: '$requestBaseUrl/products/$categoryName');
   
      
      List<productModel> productsList = [];
      for (int i = 0; i < data.length; i++) {
        productsList.add(productModel.fromJson(data[i]));
      }
      return productsList;
   
  }
}
