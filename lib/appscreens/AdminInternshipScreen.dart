// AdminInternshipScreen.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AdminInternshipScreen extends StatefulWidget {
  const AdminInternshipScreen({super.key});

  @override
  State<AdminInternshipScreen> createState() => _AdminInternshipScreenState();
}

class _AdminInternshipScreenState extends State<AdminInternshipScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ✅ Add Internship Dialog
  void _showAddInternshipDialog({String? docId, Map<String, dynamic>? data}) {
    final TextEditingController titleController =
    TextEditingController(text: data?["title"] ?? "");
    final TextEditingController companyController =
    TextEditingController(text: data?["company"] ?? "");
    final TextEditingController durationController =
    TextEditingController(text: data?["duration"] ?? "");
    final TextEditingController descriptionController =
    TextEditingController(text: data?["description"] ?? "");

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF7C3AED),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          docId == null ? "Add Internship" : "Edit",
          style: const TextStyle(color: Colors.white),
        ),
        content: SingleChildScrollView(
          child: Column(
            children: [
              _buildTextField(titleController, "Internship Title"),
              const SizedBox(height: 10),
              _buildTextField(companyController, "Company Name"),
              const SizedBox(height: 10),
              _buildTextField(durationController, "Duration (e.g. 3 months)"),
              const SizedBox(height: 10),
              _buildTextField(descriptionController, "Description",
                  maxLines: 3),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel", style: TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF7C3AED),
            ),
            onPressed: () async {
              final internshipData = {
                "title": titleController.text.trim(),
                "company": companyController.text.trim(),
                "duration": durationController.text.trim(),
                "description": descriptionController.text.trim(),
                "createdAt": FieldValue.serverTimestamp(),
              };

              if (docId == null) {
                await _firestore.collection("internships").add(internshipData);
              } else {
                await _firestore
                    .collection("internships")
                    .doc(docId)
                    .update(internshipData);
              }

              Navigator.pop(context);
            },
            child: Text(docId == null ? "Add" : "Update"),
          ),
        ],
      ),
    );
  }

  // ✅ Delete Internship
  void _deleteInternship(String docId) async {
    await _firestore.collection("internships").doc(docId).delete();
  }

  // ✅ Build Input Field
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
        title: const Text("Manage Internships"),
        backgroundColor: const Color(0xFF7C3AED),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF7C3AED),
        onPressed: () => _showAddInternshipDialog(),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestore
            .collection("internships")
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
                "No Internships Found",
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            );
          }

          final internships = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: internships.length,
            itemBuilder: (context, index) {
              final doc = internships[index];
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
                      Text("Company: ${data["company"] ?? ""}",
                          style: const TextStyle(color: Colors.white70)),
                      Text("Duration: ${data["duration"] ?? ""}",
                          style: const TextStyle(color: Colors.white70)),
                      const SizedBox(height: 4),
                      Text(data["description"] ?? "",
                          style: const TextStyle(color: Colors.white)),
                    ],
                  ),
                  trailing: PopupMenuButton(
                    color: Colors.white,
                    onSelected: (value) {
                      if (value == "edit") {
                        _showAddInternshipDialog(docId: doc.id, data: data);
                      } else if (value == "delete") {
                        _deleteInternship(doc.id);
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                          value: "edit", child: Text("Edit")),
                      const PopupMenuItem(
                          value: "delete", child: Text("Delete")),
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
