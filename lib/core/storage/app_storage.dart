import 'dart:convert';
import 'package:donate_app/core/models/location_user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart'; // استيراد موديل المستخدم

class AppStorage {
  static late SharedPreferences _prefs;
  static const String _userKey = 'user_data';
  static const String _location = 'lcation_data';
  

  // تهيئة SharedPreferences لمرة واحدة
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // حفظ بيانات المستخدم
  static Future<void> setCurrentUserData(UserModel user) async {
    final userJson = jsonEncode(user.toMap());
    await _prefs.setString(_userKey, userJson);
  }

  // استرجاع بيانات المستخدم
  static UserModel? getUser() {
    final userJson = _prefs.getString(_userKey);
    if (userJson == null) return null;
    Map<String, dynamic> data = jsonDecode(userJson);
    return UserModel.fromMap(data,data['userId']);
  }

  static String? getUserId(){
    final user =  getUser();
    return user?.userId;
  }

  static String? getUserName() {
    final user =  getUser();
    return user?.name;
  }
  static Future<void> clearUser() async {
    await _prefs.remove(_userKey);
  }

  static String? getUserType() {
    final user =  getUser();
    return user?.userType;
  }
  // التحقق من تسجيل الدخول
  static bool isLoggedIn() {
    return _prefs.containsKey(_userKey);
  }
  //                                      end User                   
  //::::::::::::::::::::::::::::::::::::: Location :::::::::::::::::::::::::::::::::::::::

  static Future<void> setLocationDataUserData(LocationUserModel locationUser) async {
    final userJson = jsonEncode(locationUser.toMap());
    await _prefs.setString(_location, userJson);
  }
    static LocationUserModel? getCurrentLocation() {
    final userJson = _prefs.getString(_location);
    if (userJson == null) return null;
    Map<String, dynamic> data = jsonDecode(userJson);
    return LocationUserModel.fromMap(data);
  }
  static bool hasSavedData()  {
    final location =  getCurrentLocation();
    return location?.city!=null;
  }

}
