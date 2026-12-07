import 'package:dio/dio.dart';
import 'package:flutter_application_1/Models/ProfileModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Profileservice {
  static Dio dio = Dio();

  static Future<Profilemodel> GetProvider() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    Response response = await dio.get('https://notesapiapp.runasp.net/api/Profile', options: Options(headers: {'Authorization': 'Bearer $token'}));
    return Profilemodel.fromJson(response.data);
  }

    static Future<void> EditProfile(String name, String email , String phone) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    Response response = await dio.put('https://notesapiapp.runasp.net/api/Profile', data: {
      'name': name,
      'email': email,
      'phone': phone
    }, options: Options(headers: {'Authorization': 'Bearer $token'}));
  }

}
