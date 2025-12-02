import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:file_picker/file_picker.dart';
import 'HomeScreen.dart';

class InternshipsScreen extends StatefulWidget {
  const InternshipsScreen({super.key});

  @override
  State<InternshipsScreen> createState() => _InternshipsScreenState();
}

class _InternshipsScreenState extends State<InternshipsScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7C3AED),
      appBar: AppBar(
        title: const Text(
          "Internships",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF7C3AED),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
          },
        ),
      ),

      // 🔹 Fetch internships from Firestore
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestore
            .collection('internships')
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(color: Colors.white));
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text(
                "Error loading internships.",
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "No internships available right now.",
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final internships = snapshot.data!.docs;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                // 🔹 Internship list
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: internships.length,
                  itemBuilder: (context, index) {
                    final data =
                    internships[index].data() as Map<String, dynamic>;
                    final title = data['title'] ?? 'Untitled Internship';
                    final duration = data['duration'] ?? 'N/A';
                    final requirements =
                        data['requirements'] ?? 'No requirements listed.';

                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 4,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.work_outline,
                                    size: 35, color: Color(0xFF7C3AED)),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    title,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Duration: $duration",
                              style: const TextStyle(
                                  fontSize: 14, color: Colors.black87),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Requirements: $requirements",
                              style: const TextStyle(
                                  fontSize: 13, color: Colors.grey),
                            ),
                            const SizedBox(height: 10),
                            Align(
                              alignment: Alignment.centerRight,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.pinkAccent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                onPressed: () {
                                  _showApplyForm(context, title);
                                },
                                child: const Text(
                                  "Apply Now",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // 🔹 Show Apply Form
  void _showApplyForm(BuildContext context, String internshipTitle) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController phoneController = TextEditingController();
    final TextEditingController cnicController = TextEditingController();
    final TextEditingController addressController = TextEditingController();
    final TextEditingController educationController = TextEditingController();
    File? resumeFile;

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              title: Text("Apply for $internshipTitle"),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildField(nameController, "Full Name"),
                    const SizedBox(height: 10),
                    _buildField(emailController, "Email"),
                    const SizedBox(height: 10),
                    _buildField(phoneController, "Phone Number"),
                    const SizedBox(height: 10),
                    _buildField(cnicController, "CNIC"),
                    const SizedBox(height: 10),
                    _buildField(addressController, "Address"),
                    const SizedBox(height: 10),
                    _buildField(educationController, "Education"),
                    const SizedBox(height: 15),

                    // 🔹 Resume Upload
                    ElevatedButton.icon(
                      onPressed: () async {
                        final result = await FilePicker.platform.pickFiles(
                          type: FileType.custom,
                          allowedExtensions: ['pdf', 'doc', 'docx'],
                        );
                        if (result != null && result.files.single.path != null) {
                          setState(() {
                            resumeFile = File(result.files.single.path!);
                          });
                        }
                      },
                      icon: const Icon(Icons.upload_file, color: Colors.white),
                      label: Text(
                        resumeFile == null
                            ? "Upload Resume (PDF/DOC)"
                            : "Selected: ${resumeFile!.path.split('/').last}",
                        style: const TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                  ),
                  onPressed: () async {
                    final name = nameController.text.trim();
                    final email = emailController.text.trim();
                    final phone = phoneController.text.trim();
                    final cnic = cnicController.text.trim();
                    final address = addressController.text.trim();
                    final education = educationController.text.trim();

                    if (name.isEmpty ||
                        email.isEmpty ||
                        phone.isEmpty ||
                        cnic.isEmpty ||
                        address.isEmpty ||
                        education.isEmpty ||
                        resumeFile == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content:
                          Text("Please fill all fields and upload resume."),
                        ),
                      );
                      return;
                    }

                    Navigator.pop(ctx);

                    try {
                      // 🔹 Upload Resume to Firebase Storage
                      final ref = _storage
                          .ref()
                          .child('resumes/${DateTime.now().millisecondsSinceEpoch}_${resumeFile!.path.split('/').last}');
                      await ref.putFile(resumeFile!);
                      final resumeUrl = await ref.getDownloadURL();

                      // 🔹 Save Application Details to Firestore
                      await _firestore
                          .collection('internshipApplications')
                          .doc() // auto-id
                          .set({
                        'internshipTitle': internshipTitle,
                        'name': name,
                        'email': email,
                        'phone': phone,
                        'cnic': cnic,
                        'address': address,
                        'education': education,
                        'resumeUrl': resumeUrl,
                        'appliedAt': FieldValue.serverTimestamp(),
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              "Successfully applied for $internshipTitle!"),
                        ),
                      );
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content:
                            Text("Error submitting form: ${e.toString()}")),
                      );
                    }
                  },
                  child: const Text(
                    "Submit",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // 🔹 Reusable Input Field
  Widget _buildField(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      ),
    );
  }
}
