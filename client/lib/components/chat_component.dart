import 'package:client/screens/VideoCallScreen.dart';
import 'package:flutter/material.dart';


class ChatComponent extends StatelessWidget {
  const ChatComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () => {
          Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const VideoCallScreen()),
            )
        },
        child: Container(
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(13)
          ),
        
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  "AlexMAN989",
                  style: TextStyle(
                    fontSize: 24
                  ),
                ),
                IconButton(
                  onPressed: () {}, 
                  icon: Icon(Icons.edit))
              ],
            ),
          ),
        ),
      ),
    );
  }
}