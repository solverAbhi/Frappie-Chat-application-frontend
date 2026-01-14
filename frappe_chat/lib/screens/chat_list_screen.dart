import 'package:flutter/material.dart';
import '../services/chat_service.dart';

class ChatListScreen extends StatefulWidget {
  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  List chats = [];

  @override
  void initState() {
    super.initState();
    loadChats();
  }

  void loadChats() async {
    chats = await ChatService.getMyChats();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Chats")),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (_, i) {
          final chat = chats[i];
          return ListTile(
            title: Text(chat["chat_name"]),
            onTap: () {
              Navigator.pushNamed(
                context,
                "/chat",
                arguments: chat["name"],
              );
            },
          );
        },
      ),
    );
  }
}
