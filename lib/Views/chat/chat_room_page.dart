import 'package:chatapp/ViewModels/chat_viewmodel.dart';
import 'package:chatapp/models/message.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

class ChatRoomPage extends StatefulWidget {
  final String roomId;
  final String currentUserId;

  ChatRoomPage({required this.roomId, required this.currentUserId});

  @override
  _ChatRoomPageState createState() => _ChatRoomPageState();
}

class _ChatRoomPageState extends State<ChatRoomPage> {
  final msgCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final vm = Provider.of<ChatViewModel>(context, listen: false);
    vm.loadMessages(widget.roomId);
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ChatViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Chat Room")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: true,
              itemCount: vm.messages.length,
              itemBuilder: (_, i) {
                final msg = vm.messages[i];
                final isMe = msg.senderId == widget.currentUserId;
                return Align(
                  alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isMe ? Colors.blue[200] : Colors.grey[300],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(msg.text),
                  ),
                );
              },
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: msgCtrl,
                  decoration: InputDecoration(
                    hintText: "Type a message...",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.send),
                onPressed: () {
                  if (msgCtrl.text.isNotEmpty) {
                    final newMsg = Message(
                      id: const Uuid().v4(),
                      senderId: widget.currentUserId,
                      text: msgCtrl.text,
                      timestamp: DateTime.now(),
                    );
                    vm.sendMessage(widget.roomId, newMsg);
                    msgCtrl.clear();
                  }
                },
              )
            ],
          ),
        ],
      ),
    );
  }
}