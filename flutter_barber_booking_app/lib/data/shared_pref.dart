import 'package:shared_preferences/shared_preferences.dart';

class SharedpreferenceHelper {
  static String userIdKey = "USERKEY";
  static String userNameKey = "USERNAMEKEY";
  static String userEmailKey = "USEREMAILKEY";

  // save user id
  static Future<bool> saveUserId(String getUserId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    return prefs.setString(userIdKey, getUserId);
  }

  // save user name
  static Future<bool> saveUserName(String getUserName) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    return prefs.setString(userNameKey, getUserName);
  }

  // save user email
  static Future<bool> saveUserEmail(String getUserEmail) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    return prefs.setString(userEmailKey, getUserEmail);
  }

  // Get user id
  static Future<String?> getUserId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    return prefs.getString(userIdKey);
  }

  // Get user name
  static Future<String?> getUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    return prefs.getString(userNameKey);
  }

  // Get user email
  static Future<String?> getUserEmail() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    return prefs.getString(userEmailKey);
  }
}
