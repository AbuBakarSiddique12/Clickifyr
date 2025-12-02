// AdminAnnouncementScreen.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AdminAnnouncementScreen extends StatefulWidget {
  const AdminAnnouncementScreen({super.key});

  @override
  State<AdminAnnouncementScreen> createState() =>
      _AdminAnnouncementScreenState();
}

class _AdminAnnouncementScreenState extends State<AdminAnnouncementScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ✅ Add/Edit Announcement Dialog
  void _showAnnouncementDialog({String? docId, Map<String, dynamic>? data}) {
    final TextEditingController titleController =
    TextEditingController(text: data?["title"] ?? "");
    final TextEditingController descController =
    TextEditingController(text: data?["description"] ?? "");

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF7C3AED),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          docId == null ? "Add Announcement" : "Edit Announcement",
          style: const TextStyle(color: Colors.white),
        ),
        content: SingleChildScrollView(
          child: Column(
            children: [
              _buildTextField(titleController, "Title"),
              const SizedBox(height: 10),
              _buildTextField(descController, "Description", maxLines: 3),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:
            const Text("Cancel", style: TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF7C3AED),
            ),
            onPressed: () async {
              final announcementData = {
                "title": titleController.text.trim(),
                "description": descController.text.trim(),
                "createdAt": FieldValue.serverTimestamp(),
              };

              if (docId == null) {
                await _firestore.collection("announcements").add(announcementData);
              } else {
                await _firestore
                    .collection("announcements")
                    .doc(docId)
                    .update(announcementData);
              }

              Navigator.pop(context);
            },
            child: Text(docId == null ? "Add" : "Update"),
          ),
        ],
      ),
    );
  }

  // ✅ Delete Announcement
  void _deleteAnnouncement(String docId) async {
    await _firestore.collection("announcements").doc(docId).delete();
  }

  // ✅ Custom Input Field
  Widget _buildTextField(TextEditingController controller, String hint,
      {int maxLines = 1}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withOpacity(0.15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7C3AED),
      appBar: AppBar(
        title: const Text("Manage Announcements"),
        backgroundColor: const Color(0xFF7C3AED),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF7C3AED),
        onPressed: () => _showAnnouncementDialog(),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestore
            .collection("announcements")
            .orderBy("createdAt", descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(color: Colors.white));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "No Announcements Found",
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            );
          }

          final announcements = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: announcements.length,
            itemBuilder: (context, index) {
              final doc = announcements[index];
              final data = doc.data() as Map<String, dynamic>;

              return Card(
                color: Colors.white.withOpacity(0.15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                margin: const EdgeInsets.only(bottom: 16),
                child: ListTile(
                  contentPadding:
                  const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  title: Text(
                    data["title"] ?? "No Title",
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(data["description"] ?? "",
                          style: const TextStyle(color: Colors.white70)),
                      const SizedBox(height: 6),
                      Text(
                        data["createdAt"] != null
                            ? (data["createdAt"] as Timestamp)
                            .toDate()
                            .toString()
                            : "",
                        style: const TextStyle(
                            color: Colors.white54, fontSize: 12),
                      ),
                    ],
                  ),
                  trailing: PopupMenuButton(
                    color: Colors.white,
                    onSelected: (value) {
                      if (value == "edit") {
                        _showAnnouncementDialog(docId: doc.id, data: data);
                      } else if (value == "delete") {
                        _deleteAnnouncement(doc.id);
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                          value: "edit", child: Text("Edit Announcement")),
                      const PopupMenuItem(
                          value: "delete", child: Text("Delete Announcement")),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
