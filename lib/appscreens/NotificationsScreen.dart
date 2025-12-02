import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  // Sample notifications list
  final List<Map<String, String>> notifications = const [
    {
      "title": "New Batch Alert",
      "subtitle": "A new batch for Flutter course has been opened.",
      "time": "2 hrs ago",
      "icon": "assets/images/it1.jpg"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF7C3AED),
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.only(left: 64.0),
          child: const Text(
            "Notifications",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white), // Back arrow white
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return _buildNotificationCard(
            title: notification["title"]!,
            subtitle: notification["subtitle"]!,
            time: notification["time"]!,
            iconPath: notification["icon"]!,
          );
        },
      ),
    );
  }

  // Notification Card
  Widget _buildNotificationCard({
    required String title,
    required String subtitle,
    required String time,
    required String iconPath,
  }) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFF7C3AED).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Image.asset(
              iconPath,
              width: 30,
              height: 30,
              fit: BoxFit.contain,
              color: const Color(0xFF7C3AED),
            ),
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.black54),
        ),
        trailing: Text(
          time,
          style: const TextStyle(fontSize: 12, color: Colors.black45),
        ),
      ),
    );
  }
}
