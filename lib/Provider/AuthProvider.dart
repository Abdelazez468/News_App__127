import 'package:flutter/material.dart';
import 'package:flutter_application_1/Models/AuthModel.dart';
import 'package:flutter_application_1/Services/AuthService.dart';

class AuthProvider extends ChangeNotifier {
  Authmodel? signUpModel;
  Authmodel? loginModel;

  login(String email, String password) async {
    try {
      loginModel = await Authservice.Login(email, password);
      notifyListeners();
    } catch (e) {
      print('Error login provider: $e');
    }
  }

  signUp(String email, String password, String name, String phone) async {
    try {
      signUpModel = await Authservice.signUp(email, password, name, phone);
      notifyListeners();
    } catch (e) {
      print('Error sign up provider: $e');
    }
  }
}
