import 'package:dio/dio.dart';
import 'package:flutter_application_1/Models/NotApp.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Notappservice {
  static Dio dio = Dio();

  static Future<NotappModel> getNotapp() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      Response response = await dio.get(
        "https://notesapiapp.runasp.net/api/Notes",
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (token != null) {
        print('Token: $token');
        print('Data: ${response.data}');

        return NotappModel.fromJson(response.data);
      } else {
        throw Exception('Token not found.');
      }
    } catch (e) {
      throw Exception('Failed to load data: $e');
    }
  }


  static Future<void> addNote(String title, String content) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      await dio.post(
        "https://notesapiapp.runasp.net/api/Notes",
        data: {'title': title, 'description': content},
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
    } catch (e) {
      throw Exception('Failed to add note: $e');
    }
  }

  static Future<void> deleteNote(int noteId) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      await dio.delete(
        "https://notesapiapp.runasp.net/api/Notes/$noteId",
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
    } catch (e) {
      throw Exception('Failed to delete note: $e');
    }
  }
}
