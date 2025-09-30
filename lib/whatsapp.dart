import 'package:app1/text%20page.dart';
import 'package:flutter/material.dart';
import 'chat page.dart';
import 'demoo.dart'; // chat page

class what extends StatefulWidget {
  const what({super.key});

  @override
  State<what> createState() => _whatState();
}

class _whatState extends State<what> {
  List<Map<String, String>> chats = [];

  Future<void> _addChat() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const text()),
    );

    if (result != null && result is Map<String, String>) {
      setState(() {
        chats.add(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          "WhatsApp",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.document_scanner_outlined),
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.camera_alt_outlined),
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.more_vert),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          final chatData = chats[index];
          return GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>ChatPage(username: '',)));
            },
            child: ListTile(
              leading: const CircleAvatar(
                backgroundImage: NetworkImage(
                    "https://cdn-icons-png.flaticon.com/512/149/149071.png"),
              ),

              title: Text(
                chatData["title"] ?? "",
                style: const TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                chatData["subtitle"] ?? "",
                style: const TextStyle(color: Colors.grey),
              ),
              trailing: Text(
                chatData["datetime"] ?? "",
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _addChat,
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
      ),
    );
  }
}
