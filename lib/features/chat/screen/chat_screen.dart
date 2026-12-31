import 'package:flutter/material.dart';

class ChatScreenUI extends StatelessWidget {
  final TextEditingController inputMessageController = TextEditingController();

  ChatScreenUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: _buildBody(context),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      title: const Text('Chat Screen'),
      backgroundColor: Theme.of(context).primaryColor,
      leading: const BackButton(),
      actions: const [
        Padding(
          padding: EdgeInsets.all(8.0),
          child: CircleAvatar(
            radius: 20,
            child: Icon(Icons.person_outline),
          ),
        )
      ],
    );
  }

  Widget _buildBody(BuildContext context) {
    return Column(
      children: [
        Expanded(child: _buildMessagesList()),
        _buildMessageInput(context),
      ],
    );
  }

  Widget _buildMessagesList() {
    return ListView.builder(
      reverse: true,
      itemCount: 20,
      itemBuilder: (context, index) {
        final isMe = index.isEven;
        return Align(
          alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: isMe ? Colors.blue[100] : Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text('Message #$index'),
          ),
        );
      },
    );
  }

  Widget _buildMessageInput(BuildContext context) {
    return Container(
      color: Theme.of(context).cardColor,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.image),
            onPressed: () {}, // للربط لاحقًا
          ),
          Expanded(
            child: TextField(
              controller: inputMessageController,
              decoration: const InputDecoration.collapsed(
                hintText: 'Type here...',
              ),
              maxLines: null,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: () {}, // للربط لاحقًا
          ),
        ],
      ),
    );
  }
}
