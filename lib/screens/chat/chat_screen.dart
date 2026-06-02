import 'package:flutter/material.dart';
import '../../services/firestore_service.dart';

class ChatScreen extends StatefulWidget {
  final String currentUserId;
  final String otherUserId;

  const ChatScreen({
    super.key,
    required this.currentUserId,
    required this.otherUserId,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController controller = TextEditingController();

  final FirestoreService firestore = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chat")),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder(
              stream: firestore.getMessages(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final docs = snapshot.data!.docs.where((doc) {
                  final data = doc.data() as Map<String, dynamic>;

                  return (data['senderId'] == widget.currentUserId &&
                          data['receiverId'] == widget.otherUserId) ||
                      (data['senderId'] == widget.otherUserId &&
                          data['receiverId'] == widget.currentUserId);
                }).toList();

                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (_, index) {
                    final data = docs[index].data() as Map<String, dynamic>;

                    return ListTile(title: Text(data['content']));
                  },
                );
              },
            ),
          ),
          Row(
            children: [
              Expanded(child: TextField(controller: controller)),
              IconButton(
                icon: const Icon(Icons.send),
                onPressed: () async {
                  await firestore.sendMessage(
                    senderId: widget.currentUserId,
                    receiverId: widget.otherUserId,
                    content: controller.text,
                  );

                  controller.clear();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
