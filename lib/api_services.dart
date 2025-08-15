import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:login_api/model.dart';

class ApiServices {
  Future<LoginModel?> loginWithModel(
    String email,
    String username,
    String password,
  ) async {
    try {
      final url = Uri.parse('https://reqres.in/api/login');
      final res = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'x-api-key': 'reqres-free-v1', // <-- use your key if you have one
        },
        body: jsonEncode({
          'email': email, // use provided email
          'password': password, // use provided password
        }),
      );

      if (res.statusCode == 200) {
        return await compute(parseLoginModel, res.body);
      } else {
        if (kDebugMode) {
          print('Failed ${res.statusCode}: ${res.body}');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error: $e');
      }
    }
    return null;
  }

  LoginModel parseLoginModel(String body) {
    return LoginModel.fromJson(json.decode(body));
  }
}
