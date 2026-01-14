import 'package:flutter/material.dart';
import '../services/chat_service.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;
  const ChatScreen(this.chatId);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  List messages = [];
  final controller = TextEditingController();

  void loadMessages() async {
    final data = await ChatService.getMessages(widget.chatId);
    setState(() => messages = data);
  }

  void send() async {
    await ChatService.sendMessage(widget.chatId, controller.text);
    controller.clear();
    loadMessages();
  }

  @override
  void initState() {
    super.initState();
    loadMessages();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chat")),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: messages
                  .map((m) => ListTile(
                title: Text(m["message"]),
                subtitle: Text(m["sender"]),
              ))
                  .toList(),
            ),
          ),
          Row(
            children: [
              Expanded(child: TextField(controller: controller)),
              IconButton(icon: const Icon(Icons.send), onPressed: send)
            ],
          )
        ],
      ),
    );
  }
}
