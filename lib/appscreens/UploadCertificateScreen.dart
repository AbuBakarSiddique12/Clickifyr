import 'dart:io';
import 'package:flutter/material.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_database/firebase_database.dart';

class UploadCertificateScreen extends StatefulWidget {
  const UploadCertificateScreen({super.key});

  @override
  State<UploadCertificateScreen> createState() => _UploadCertificateScreenState();
}

class _UploadCertificateScreenState extends State<UploadCertificateScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController studentNameController = TextEditingController();
  final TextEditingController courseNameController = TextEditingController();
  final TextEditingController dateController = TextEditingController();

  bool isLoading = false;
  File? selectedFile;
  String? fileName;

  // --------------------------
  // PICK FILE (PDF / IMAGE)
  // --------------------------
  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png'],
    );

    if (result != null && result.files.single.path != null) {
      setState(() {
        selectedFile = File(result.files.single.path!);
        fileName = result.files.single.name;
      });
    }
  }

  // --------------------------
  // UPLOAD TO STORAGE + SAVE IN REALTIME DATABASE
  // --------------------------
  Future<void> _uploadCertificate() async {
    if (!_formKey.currentState!.validate() || selectedFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields and upload a file")),
      );
      return;
    }

    try {
      setState(() => isLoading = true);

      // 🔹 FILE STORAGE PATH
      final storageRef = FirebaseStorage.instance.ref().child(
        "certificates/${DateTime.now().millisecondsSinceEpoch}_$fileName",
      );

      // 🔹 Upload file
      await storageRef.putFile(selectedFile!);

      // 🔹 Get URL
      String fileUrl = await storageRef.getDownloadURL();

      // 🔹 Save DATA into Realtime Database
      DatabaseReference dbRef = FirebaseDatabase.instance.ref("certificates").push();

      await dbRef.set({
        "studentName": studentNameController.text.trim(),
        "courseName": courseNameController.text.trim(),
        "date": dateController.text.trim(),
        "fileUrl": fileUrl,
        "uploadedAt": DateTime.now().toString(),
      });

      // Reset fields
      setState(() {
        isLoading = false;
        studentNameController.clear();
        courseNameController.clear();
        dateController.clear();
        selectedFile = null;
        fileName = null;
      });

      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Certificate uploaded successfully")),
      );
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Upload failed: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7C3AED),
      appBar: AppBar(
        backgroundColor: const Color(0xFF7C3AED),
        elevation: 0,
        title: const Text(
          "Upload Certificate",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildTextField("Student Name", studentNameController),
                _buildTextField("Course Name", courseNameController),
                _buildTextField("Date (e.g., 12 Jan 2025)", dateController),

                const SizedBox(height: 20),

                // File picker
                GestureDetector(
                  onTap: _pickFile,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.upload_file, color: Colors.white),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            fileName ?? "Upload PDF/Image",
                            style: const TextStyle(color: Colors.white70),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Submit button
                isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: _uploadCertificate,
                  child: const Text(
                    "Upload Certificate",
                    style: TextStyle(color: Color(0xFF7C3AED)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --------------------------
  // REUSABLE TEXT FIELD
  // --------------------------
  Widget _buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          filled: true,
          fillColor: Colors.white.withOpacity(0.1),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        validator: (value) => value!.isEmpty ? "Enter $label" : null,
      ),
    );
  }
}
