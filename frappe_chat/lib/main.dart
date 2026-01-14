import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/chat_list_screen.dart';
import 'screens/chat_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: "/",
      routes: {
        "/": (_) => LoginScreen(),
        "/chats": (_) => ChatListScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == "/chat") {
          final chatId = settings.arguments as String;
          return MaterialPageRoute(
            builder: (_) => ChatScreen(chatId),
          );
        }
        return null;
      },
    );
  }
}


