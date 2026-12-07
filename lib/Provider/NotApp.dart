import 'package:flutter/material.dart';
import 'package:flutter_application_1/Models/NotApp.dart';
import 'package:flutter_application_1/Services/NotAppService.dart';

class NotappProvider extends ChangeNotifier
{
  NotappModel? notappModel;

  getAllNotapp() async {
    try {
      notappModel = await Notappservice.getNotapp();
      notifyListeners();
    } catch (e) {
      print('Error fetching notes: $e');
    }
  }

  addNote(String title, String content) async {
    try {
      await Notappservice.addNote(title, content);
      await getAllNotapp(); 
    } catch (e) {
      print('Error adding note: $e');
    }
  }

  deleteNote(int noteId) async {
    try {
      await Notappservice.deleteNote(noteId);
      await getAllNotapp(); 
    } catch (e) {
      print('Error deleting note: $e');
    }
  }
}