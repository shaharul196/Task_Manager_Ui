import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_manager_app_01/data/models/user_model.dart';

class AuthController {
  static UserModel? userModel;
  static String? accessToken;

  static const String _userKey = 'user-data';
  static const String _tokenKey = 'token';

  static Future<void> saveUserData(UserModel model, String token) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString(_userKey, jsonEncode(model.toJson()));
    sharedPreferences.setString(_tokenKey, token);
    userModel = model;
    accessToken = token;
  }

  static Future<void> getUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    userModel = UserModel.fromJson(
      jsonDecode(sharedPreferences.getString(_userKey)!),
    );
    accessToken = sharedPreferences.getString(_tokenKey);
  }

  static Future<bool> isUserLoggedIn() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? token = sharedPreferences.getString(_tokenKey);
    if(token != null){
      await getUserData();
       return true;
    }else {
      return false;
    }
  }

  // static String? accessToken;
  //
  // static Future<void> setData(String token) async {
  //   SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  //   await sharedPreferences.setString('key', token);
  //   accessToken = token;
  // }
  //
  // static Future<void> getData() async {
  //   SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  //   sharedPreferences.getString('key');
  //   accessToken = sharedPreferences.getString('key');
  // }
  //
  // static Future<bool> isAlreadyLoggedIn() async {
  //   SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  //   String? token = sharedPreferences.getString('key');
  //   if(token != null){
  //     await getData();
  //     return true;
  //   }
  //   return false;
  // }
}
