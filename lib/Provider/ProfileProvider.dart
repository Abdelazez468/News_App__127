import 'package:flutter/material.dart';
import 'package:flutter_application_1/Models/ProfileModel.dart';
import 'package:flutter_application_1/Services/ProfileService.dart';

class Profileprovider extends ChangeNotifier
{
  Profilemodel? profilemodel;

  getProfile() async {
    try {
      profilemodel = await Profileservice.GetProvider();
      notifyListeners();
    } catch (e) {
      print('Error get profile: $e');
      print('Error get profile: $e');
    }
  }


  editProfile(String name, String email , String phone) async {
    try {
      await Profileservice.EditProfile(name, email , phone);
      await getProfile(); 
    } catch (e) {
      print('Error edit profile: $e');
      print('Error edit profile: $e');
    }
  }
}