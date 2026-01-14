import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';

class AuthService {
  static String? sid;

  static Future<bool> login(String email, String password) async {
    final response = await http.post(
      Uri.parse(AppConfig.login),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "usr": email,
        "pwd": password,
      }),
    );

    if (response.statusCode == 200) {
      final cookies = response.headers['set-cookie'];
      if (cookies != null) {
        sid = cookies.split(';').first;
        return true;
      }
    }
    return false;
  }
}
