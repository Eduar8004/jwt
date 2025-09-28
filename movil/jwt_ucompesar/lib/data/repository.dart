import 'package:http/http.dart' as http;
import 'package:jwt_ucompesar/models/products_model.dart';
import 'package:jwt_ucompesar/models/user_response_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import 'package:jwt_ucompesar/models/login_response_model.dart';

class Repository {
  Future<LoginResponseModel> serviceLogin(String email, String pass) async {
    late LoginResponseModel respose;
    final prefs = await SharedPreferences.getInstance();
    final key = 'token';
    final value = prefs.get(key) ?? 0;
    // This example uses the Google Books API to search for books about http.
    // https://developers.google.com/books/docs/overview
    var url = Uri.parse('https://api.escuelajs.co/api/v1/auth/login');

    // Await the http get response, then decode the json-formatted response.
    var response = await http.post(
      url,
      body: {"email": email, "password": pass},
    );
    if (response.statusCode == 201) {
      var jsonResponse = jsonDecode(response.body) as Map<String, dynamic>;
      respose = LoginResponseModel.fromJson(jsonResponse);
    } else {
      var jsonResponse = jsonDecode(response.body) as Map<String, dynamic>;
      respose = LoginResponseModel.fromJson(jsonResponse);
    }
    return respose;
  }

  Future<UserResponseModel> serviceUser() async {
    late UserResponseModel respose;
    final prefs = await SharedPreferences.getInstance();
    final key = 'token';
    final value = prefs.get(key) ?? 0;
    // This example uses the Google Books API to search for books about http.
    // https://developers.google.com/books/docs/overview
    var url = Uri.parse('https://api.escuelajs.co/api/v1/auth/profile');

    // Await the http get response, then decode the json-formatted response.
    var response = await http.get(
      url,
      headers: {'Authorization': 'Bearer $value'},
    );
    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body) as Map<String, dynamic>;
      respose = UserResponseModel.fromJson(jsonResponse);
    } else {
      print('Request failed with status: ${response.statusCode}.');
    }
    return respose;
  }

  Future<List<EncryptTokenModel>> serviceProducts() async {
    List<EncryptTokenModel> elements = [];
    late EncryptTokenModel product;
    final prefs = await SharedPreferences.getInstance();
    // This example uses the Google Books API to search for books about http.
    // https://developers.google.com/books/docs/overview
    var url = Uri.parse('https://api.escuelajs.co/api/v1/products');

    // Await the http get response, then decode the json-formatted response.
    var response = await http.get(url);
    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      for (var element in jsonResponse) {
        product = EncryptTokenModel.fromJson(element);
        elements.add(product);
      }
    } else {
      print('Request failed with status: ${response.statusCode}.');
    }
    return elements;
  }

  save(String token) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'token';
    final value = token;
    prefs.setString(key, value);
  }

  read() async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'token';
    final value = prefs.get(key) ?? 0;
    print('read : $value');
  }

  shoppingCart() async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'shopping';
    final value = prefs.get(key) ?? 0;
    print('read : $value');
  }
}
