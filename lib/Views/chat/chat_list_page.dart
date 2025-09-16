import 'package:chatapp/ViewModels/chat_list_viewmodel.dart';
import 'package:chatapp/ViewModels/chat_viewmodel.dart';
import 'package:chatapp/models/chat_room.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'chat_room_page.dart';

class ChatListPage extends StatefulWidget {
  final String currentUserId;

  ChatListPage({required this.currentUserId});

  @override
  _ChatListPageState createState() => _ChatListPageState();
}

class _ChatListPageState extends State<ChatListPage> {
  @override
  void initState() {
    super.initState();
    final vm = Provider.of<ChatListViewModel>(context, listen: false);
    vm.loadRooms(widget.currentUserId);
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ChatListViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Chat Rooms"),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () async {
              final newRoom = ChatRoom(
                id: const Uuid().v4(),
                participants: [widget.currentUserId, "otherUserId"],
                createdAt: DateTime.now(),
              );
              await vm.createRoom(newRoom);
            },
          )
        ],
      ),
      body: vm.rooms.isEmpty
          ? Center(child: Text("No chat rooms"))
          : ListView.builder(
        itemCount: vm.rooms.length,
        itemBuilder: (context, i) {
          final room = vm.rooms[i];
          return ListTile(
            leading: Icon(Icons.chat_bubble),
            title: Text("Room ID: ${room.id}"),
            subtitle: Text("Members: ${room.participants.join(", ")}"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChatRoomPage(
                    roomId: room.id,
                    currentUserId: widget.currentUserId,
                  ),
                  /*builder: (_) => ChatRoomPage(
                    roomId: room.id,
                    currentUserId: widget.currentUserId,
                  ),*/
                ),
              );
            },
          );
        },
      ),
    );
  }
}