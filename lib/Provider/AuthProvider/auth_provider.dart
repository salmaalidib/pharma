import 'dart:convert';
import 'package:pharma/Constants/Url.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'dart:io';

class AuthenticationProvider extends ChangeNotifier {
  //base url
  final requestBaseUrl = UrlApp.baseUrl;
  bool _isLoading = false;
  String _resMessage = '';

  //Getter
  bool get isLoading => _isLoading;
  String get resMessage => _resMessage;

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
      "first_Name": firstName,
      "last_Name": lastName,
      "email": email,
      "password": password,
      "Pharmacy_Location": location,
    };
    print(body);

    try {
      http.Response req =
          await http.post(Uri.parse(url), body: json.encode(body));
      if (req.statusCode == 200 || req.statusCode == 201) {
        final res = json.decode(req.body);
        print(res.body);
        _isLoading = false;
        _resMessage = 'Account created!';
        notifyListeners();
      } else {
        final res = json.decode(req.body);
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
  }

//login

  void loginUser({
    required String email,
    required String password,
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
      http.Response req =
          await http.post(Uri.parse(url), body: json.encode(body));
      if (req.statusCode == 200 || req.statusCode == 201) {
        final res = json.decode(req.body);
        print(res.body);
        _isLoading = false;
        _resMessage = 'Login Successfully!';
        notifyListeners();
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
