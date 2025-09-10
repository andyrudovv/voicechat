import 'package:client/components/chat_component.dart';
import 'package:flutter/material.dart';


class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            ChatComponent(),
            ChatComponent(),
            ChatComponent(),
            ChatComponent(),
            ChatComponent(),
            ChatComponent(),
            ChatComponent(),
            ChatComponent(),
          ],
        ),
      ),
      floatingActionButton: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.blueGrey,
          borderRadius: BorderRadius.circular(13)
        ),
        child: IconButton(
          icon: const Icon(Icons.add, color: Colors.black), 
          onPressed: () {  },
        ),
      )
    );
  }
}