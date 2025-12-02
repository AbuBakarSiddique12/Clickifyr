import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'HomeScreen.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7C3AED),
      appBar: AppBar(
        title: const Text(
          "Available Courses",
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

      // 🔹 Real-time Firestore Stream
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestore
            .collection('courses')
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text(
                "Error loading courses. Please try again later.",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "No courses available right now.",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            );
          }

          final courses = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: courses.length,
            itemBuilder: (context, index) {
              final data = courses[index].data() as Map<String, dynamic>;

              final name = data['name'] ?? 'Untitled Course';
              final instructor = data['instructor'] ?? 'Unknown';
              final duration = data['duration'] ?? 'N/A';
              final fee = data['fee'] ?? 'N/A';

              final createdAt = (data['createdAt'] != null &&
                  data['createdAt'] is Timestamp)
                  ? (data['createdAt'] as Timestamp).toDate()
                  : null;

              final deadline = (data['deadline'] != null &&
                  data['deadline'] is Timestamp)
                  ? (data['deadline'] as Timestamp).toDate()
                  : null;

              return Card(
                color: Colors.white,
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
                          const Icon(
                            Icons.school,
                            size: 35,
                            color: Color(0xFF7C3AED),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text("Instructor: $instructor",
                          style: const TextStyle(
                              fontSize: 14, color: Colors.black87)),
                      const SizedBox(height: 4),
                      Text("Duration: $duration",
                          style: const TextStyle(
                              fontSize: 14, color: Colors.black87)),
                      const SizedBox(height: 4),
                      Text("Fee: Rs. $fee",
                          style: const TextStyle(
                              fontSize: 14, color: Colors.black87)),
                      const SizedBox(height: 4),

                      if (createdAt != null)
                        Text(
                          "Added on: ${DateFormat('dd MMM yyyy').format(createdAt)}",
                          style: const TextStyle(
                              fontSize: 13, color: Colors.grey),
                        ),

                      if (deadline != null)
                        Text(
                          "Apply Before: ${DateFormat('dd MMM yyyy').format(deadline)}",
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.redAccent,
                            fontWeight: FontWeight.w600,
                          ),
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
                            _showEnrollmentForm(context, name);
                          },
                          child: const Text(
                            "Enroll Now",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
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

  // 🔹 Full Enrollment Form with User Details
  void _showEnrollmentForm(BuildContext context, String courseName) {
    final TextEditingController fullNameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController phoneController = TextEditingController();
    final TextEditingController cnicController = TextEditingController();
    final TextEditingController addressController = TextEditingController();
    final TextEditingController educationController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: Text("Enroll for $courseName"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildInput(fullNameController, "Full Name"),
                const SizedBox(height: 10),
                _buildInput(emailController, "Email"),
                const SizedBox(height: 10),
                _buildInput(phoneController, "Phone Number"),
                const SizedBox(height: 10),
                _buildInput(cnicController, "CNIC"),
                const SizedBox(height: 10),
                _buildInput(addressController, "Address"),
                const SizedBox(height: 10),
                _buildInput(educationController, "Education / Qualification"),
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
                final fullName = fullNameController.text.trim();
                final email = emailController.text.trim();
                final phone = phoneController.text.trim();
                final cnic = cnicController.text.trim();
                final address = addressController.text.trim();
                final education = educationController.text.trim();

                if (fullName.isEmpty ||
                    email.isEmpty ||
                    phone.isEmpty ||
                    cnic.isEmpty ||
                    address.isEmpty ||
                    education.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please fill all fields."),
                    ),
                  );
                  return;
                }

                Navigator.pop(ctx);

                try {
                  await _firestore.collection('enrollments').add({
                    'studentName': fullName,
                    'studentEmail': email,
                    'studentPhone': phone,
                    'studentCNIC': cnic,
                    'studentAddress': address,
                    'studentEducation': education,
                    'courseName': courseName,
                    'timestamp': FieldValue.serverTimestamp(),
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Successfully enrolled in $courseName!"),
                    ),
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Error: ${e.toString()}"),
                    ),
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
  }

  // 🔹 Helper Widget for Text Fields
  Widget _buildInput(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      ),
    );
  }
}
