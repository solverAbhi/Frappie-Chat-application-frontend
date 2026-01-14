class AppConfig {
  // Emulator
  static const String baseUrl = "http://10.0.2.2:8000";

  // APIs
  static const String login = "$baseUrl/api/method/login";
  static const String getChats =
      "$baseUrl/api/method/chat_app.api.chat.get_my_chats";
  static const String getMessages =
      "$baseUrl/api/method/chat_app.api.chat.get_chat_messages";
  static const String sendMessage =
      "$baseUrl/api/method/chat_app.api.chat.send_message";

  // Socket
  static const String socketUrl = "http://10.0.2.2:9000";
}




