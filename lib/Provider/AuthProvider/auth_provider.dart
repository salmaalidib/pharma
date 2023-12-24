import 'dart:convert';
import 'package:pharma/Constants/Url.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:pharma/Provider/AuthProvider/Database/db_provider.dart';
import 'package:pharma/Screens/homePage.dart';
import 'package:pharma/Screens/login.dart';
import 'dart:io';

import 'package:pharma/Utils/routers.dart';

class AuthenticationProvider extends ChangeNotifier {
  //base url
  final requestBaseUrl = UrlApp.baseUrl;
  bool _isLoading = false;
  String _resMessage = '';

  bool get isLoading => _isLoading;
  String get resMessage => _resMessage;

  //Getter
  void registerUser({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String location,
    BuildContext? context,
  }) async {
    _isLoading = true;
    notifyListeners();

    String url = "$requestBaseUrl/auth/signUp/";

    final body = {
      "first_name": firstName,
      "last_name": lastName,
      "email": email,
      "password": password,
      "pharmacy_location": location,
    };
    print(body);

    try {
      http.Response req = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(body),
      );
      if (req.statusCode == 200 || req.statusCode == 201) {
        final Map<String, dynamic> res = json.decode(req.body);
        // print(res.body);
         final token = res['token'];
        _isLoading = false;
        _resMessage = 'Account created!';
        notifyListeners();
      } else {
        final Map<String, dynamic> res = json.decode(req.body);
        print(res);
        _isLoading = false;
        notifyListeners();
        PageNavigator(ctx: context).nextPage(page: const MyLogin());
      }
    } catch (e) {
      _isLoading = false;
      print("Error:$e");
      _resMessage = 'Error:$e';
      notifyListeners();
    }
  }

// login

  void loginUser({
    required String email,
    required String password,
    BuildContext? context,
  }) async {
    _isLoading = true;
    notifyListeners();

    String url = "$requestBaseUrl/auth/signIn/";

    final body = {
      "email": email,
      "password": password,
    };
    print(body);

    try {
      http.Response req = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(body),
      );
      if (req.statusCode == 200 || req.statusCode == 201) {
        
        final res = json.decode(req.body);
        print('salma');
        _isLoading = false;
        _resMessage = 'Login Successfully!';
        notifyListeners();
        //save users data and then navigate to homepage
        // final userId = res['user']['id'];
        final token = res['token'];
        // print(userId);
        print(token);
        DatabaseProvider().saveToken(token);
        // DatabaseProvider().saveUserId(userId);
        PageNavigator(ctx: context).nextPageOnly(page: HomePage());
      } else {
        final res = json.decode(req.body);
        _resMessage = res['message'];
        print(res);
        _isLoading = false;
        notifyListeners();
      }
    } on SocketException catch (_) {
      _isLoading = false;
      _resMessage = "internet connection is not avilable";
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _resMessage = 'Please try again';
      notifyListeners();
    }

    void clear() {
      _resMessage = "";
      //_isLoading= false;
      notifyListeners();
    }
  }
}
// //  actions: [
// //           IconButton(
// //               onPressed: () {
// //                 DatabaseProvider().logOut(context);
// //               },
// //               icon: const Icon(Icons.exit_to_app))
// //         ],