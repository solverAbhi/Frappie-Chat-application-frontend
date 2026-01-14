import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';
import 'auth_service.dart';

class ChatService {
  static Future<List<dynamic>> getMyChats() async {
    final res = await http.get(
      Uri.parse(AppConfig.getChats),
      headers: {
        "Cookie": AuthService.sid ?? "",
      },
    );

    if (res.statusCode == 200) {
      return jsonDecode(res.body)["message"];
    }
    return [];
  }

  static Future<List<dynamic>> getMessages(String chatId) async {
    final res = await http.get(
      Uri.parse("${AppConfig.getMessages}?chat=$chatId"),
      headers: {
        "Cookie": AuthService.sid ?? "",
      },
    );

    if (res.statusCode == 200) {
      return jsonDecode(res.body)["message"];
    }
    return [];
  }

  static Future<void> sendMessage(String chatId, String message) async {
    await http.post(
      Uri.parse(AppConfig.sendMessage),
      headers: {
        "Content-Type": "application/json",
        "Cookie": AuthService.sid ?? "",
      },
      body: jsonEncode({
        "chat": chatId,
        "message": message,
      }),
    );
  }
}
