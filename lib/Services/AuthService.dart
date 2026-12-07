import 'package:dio/dio.dart';
import 'package:flutter_application_1/Models/AuthModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Authservice {
  static Dio dio = new Dio();

  static Future<Authmodel> Login(String email, String password) async {
    try {
      Response response = await dio.post(
        'https://notesapiapp.runasp.net/api/Auth/login',
        data: {'email': email, 'password': password},
      );

      if (response.data["status"] == true) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setString('token', response.data['data']['token']);
        print('Login successful Token: ${response.data['data']['token']}');
      } else {
        print('Login failed');
      }
      return Authmodel.fromJson(response.data);
    } catch (e) {
            print('Error login: $e');

      throw Exception('Failed to login: $e');
    }
  }

  static Future<Authmodel> signUp(
    String email,
    String password,
    String name,
    String phone,
  ) async {


    try {
      Response response = await dio.post(
        'https://notesapiapp.runasp.net/api/Auth/register',
        data: {
          'email': email,
          'password': password,
          'name': name,
          'phone': phone,
        },
      );
      return Authmodel.fromJson(response.data);
    } catch (e) {
      print('Error sign up: $e');
      throw Exception('Failed to sign up: $e');
    }
  }
}
