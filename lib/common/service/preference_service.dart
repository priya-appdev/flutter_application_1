import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/Auth/models/user_model.dart';

class PreferenceService {

  static Future<void> saveUser(UserModel user) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString('userModel', jsonEncode(user.toJson()));
  }

  static Future<UserModel?> getUser() async {
    final pref = await SharedPreferences.getInstance();
    final userData = pref.getString('userModel');

    if (userData == null) return null;

    return UserModel.fromJson(jsonDecode(userData));
  }
  
}
