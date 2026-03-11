import 'dart:convert';
import 'package:diplomado_proyfinal/data/dto/login_dto.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {

  static const String userKey = "user_session";

  static Future<void> saveUser(LoginDto user) async {

    final prefs = await SharedPreferences.getInstance();

    final jsonUser = jsonEncode(user.toFields());

    await prefs.setString(userKey, jsonUser);
  }

  static Future<LoginDto?> getUser() async {

    final prefs = await SharedPreferences.getInstance();

    final jsonUser = prefs.getString(userKey);

    if (jsonUser == null) return null;

    return LoginDto.fromJson(jsonDecode(jsonUser));
  }

  static Future<void> clearSession() async {

    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(userKey);
  }
}