import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:protection/models/user_model.dart';
import 'package:protection/utils/constants.dart';

class ProfileService {

  static Future<User> getProfile(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/auth/me'), // ⚡ لاحظ إضافة /auth/me حسب route
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      return User.fromJson(json.decode(response.body));
    } else {
      throw Exception("Failed to load profile");
    }
  }
}
