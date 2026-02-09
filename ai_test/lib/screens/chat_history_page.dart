import 'package:flutter/material.dart';

class ChatHistoryPage extends StatelessWidget {
  const ChatHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chat History"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ChatHistoryTile(
            title: "Doctor",
            lastMessage: "You should rest and drink more water.",
            time: "2 min ago",
            isUnread: true,
            icon: Icons.medical_services_outlined,
          ),
          ChatHistoryTile(
            title: "Lawyer",
            lastMessage: "Here’s what you need to know about contracts.",
            time: "1 hour ago",
            isUnread: false,
            icon: Icons.gavel_outlined,
          ),
          ChatHistoryTile(
            title: "Chef",
            lastMessage: "Try adding garlic for better flavor 🍝",
            time: "Yesterday",
            isUnread: false,
            icon: Icons.restaurant_menu,
          ),
          ChatHistoryTile(
            title: "Web Developer",
            lastMessage: "Use a StatefulWidget for this case.",
            time: "2 days ago",
            isUnread: false,
            icon: Icons.code,
          ),
        ],
      ),
    );
  }
}
class ChatHistoryTile extends StatelessWidget {
  final String title;
  final String lastMessage;
  final String time;
  final bool isUnread;
  final IconData icon;

  const ChatHistoryTile({
    super.key,
    required this.title,
    required this.lastMessage,
    required this.time,
    required this.isUnread,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // 🤖 AI Icon
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.pinkAccent.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Colors.pinkAccent,
              size: 26,
            ),
          ),

          const SizedBox(width: 12),

          // 💬 Chat Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  lastMessage,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // ⏰ Time & unread
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                time,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.black38,
                ),
              ),
              const SizedBox(height: 6),
              if (isUnread)
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.pinkAccent,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

