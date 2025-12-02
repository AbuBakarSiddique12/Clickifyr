// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class AdminCoursesScreen extends StatefulWidget {
//   const AdminCoursesScreen({super.key});
//
//   @override
//   State<AdminCoursesScreen> createState() => _AdminCoursesScreenState();
// }
//
// class _AdminCoursesScreenState extends State<AdminCoursesScreen> {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//
//   // ✅ Add/Edit Course Dialog
//   void _showCourseDialog({String? docId, Map<String, dynamic>? data}) {
//     final TextEditingController nameController =
//     TextEditingController(text: data?["name"] ?? "");
//     final TextEditingController durationController =
//     TextEditingController(text: data?["duration"] ?? "");
//     final TextEditingController feeController =
//     TextEditingController(text: data?["fee"] ?? "");
//     final TextEditingController instructorController =
//     TextEditingController(text: data?["instructor"] ?? "");
//
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         backgroundColor: const Color(0xFF7C3AED),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         title: Text(
//           docId == null ? "Add Course" : "Edit Course",
//           style: const TextStyle(color: Colors.white),
//         ),
//         content: SingleChildScrollView(
//           child: Column(
//             children: [
//               _buildTextField(nameController, "Course Name"),
//               const SizedBox(height: 10),
//               _buildTextField(durationController, "Duration (e.g., 2 Months)"),
//               const SizedBox(height: 10),
//               _buildTextField(feeController, "Fee (PKR)", isNumber: true),
//               const SizedBox(height: 10),
//               _buildTextField(instructorController, "Instructor"),
//             ],
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child:
//             const Text("Cancel", style: TextStyle(color: Colors.white70)),
//           ),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.white,
//               foregroundColor: const Color(0xFF7C3AED),
//             ),
//             onPressed: () async {
//               final courseData = {
//                 "name": nameController.text.trim(),
//                 "duration": durationController.text.trim(),
//                 "fee": feeController.text.trim(),
//                 "instructor": instructorController.text.trim(),
//                 "createdAt": FieldValue.serverTimestamp(),
//               };
//
//               if (docId == null) {
//                 await _firestore.collection("courses").add(courseData);
//               } else {
//                 await _firestore
//                     .collection("courses")
//                     .doc(docId)
//                     .update(courseData);
//               }
//
//               Navigator.pop(context);
//             },
//             child: Text(docId == null ? "Add" : "Update"),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // ✅ Delete Course
//   void _deleteCourse(String docId) async {
//     await _firestore.collection("courses").doc(docId).delete();
//   }
//
//   // ✅ Custom Input Field
//   Widget _buildTextField(TextEditingController controller, String hint,
//       {bool isNumber = false}) {
//     return TextField(
//       controller: controller,
//       keyboardType: isNumber ? TextInputType.number : TextInputType.text,
//       style: const TextStyle(color: Colors.white),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: const TextStyle(color: Colors.white70),
//         filled: true,
//         fillColor: Colors.white.withOpacity(0.15),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF7C3AED),
//       appBar: AppBar(
//         title: const Text("Manage Courses"),
//         backgroundColor: const Color(0xFF7C3AED),
//         foregroundColor: Colors.white,
//         elevation: 0,
//       ),
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.white,
//         foregroundColor: const Color(0xFF7C3AED),
//         onPressed: () => _showCourseDialog(),
//         child: const Icon(Icons.add),
//       ),
//       body: StreamBuilder<QuerySnapshot>(
//         stream: _firestore
//             .collection("courses")
//             .orderBy("createdAt", descending: true)
//             .snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(
//                 child: CircularProgressIndicator(color: Colors.white));
//           }
//
//           if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//             return const Center(
//               child: Text(
//                 "No Courses Found",
//                 style: TextStyle(color: Colors.white70, fontSize: 16),
//               ),
//             );
//           }
//
//           final courses = snapshot.data!.docs;
//
//           return ListView.builder(
//             padding: const EdgeInsets.all(16),
//             itemCount: courses.length,
//             itemBuilder: (context, index) {
//               final doc = courses[index];
//               final data = doc.data() as Map<String, dynamic>;
//
//               return Card(
//                 color: Colors.white.withOpacity(0.15),
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(16)),
//                 margin: const EdgeInsets.only(bottom: 16),
//                 child: ListTile(
//                   contentPadding:
//                   const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//                   title: Text(
//                     data["name"] ?? "Unnamed Course",
//                     style: const TextStyle(
//                         color: Colors.white, fontWeight: FontWeight.bold),
//                   ),
//                   subtitle: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const SizedBox(height: 4),
//                       Text("Duration: ${data["duration"] ?? "N/A"}",
//                           style: const TextStyle(color: Colors.white70)),
//                       Text("Fee: ${data["fee"] ?? "N/A"} PKR",
//                           style: const TextStyle(color: Colors.white70)),
//                       Text("Instructor: ${data["instructor"] ?? "N/A"}",
//                           style: const TextStyle(color: Colors.white70)),
//                     ],
//                   ),
//                   trailing: PopupMenuButton(
//                     color: Colors.white,
//                     onSelected: (value) {
//                       if (value == "edit") {
//                         _showCourseDialog(docId: doc.id, data: data);
//                       } else if (value == "delete") {
//                         _deleteCourse(doc.id);
//                       }
//                     },
//                     itemBuilder: (context) => [
//                       const PopupMenuItem(
//                           value: "edit", child: Text("Edit Course")),
//                       const PopupMenuItem(
//                           value: "delete", child: Text("Delete Course")),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart'; // ✅ For date formatting

class AdminCoursesScreen extends StatefulWidget {
  const AdminCoursesScreen({super.key});

  @override
  State<AdminCoursesScreen> createState() => _AdminCoursesScreenState();
}

class _AdminCoursesScreenState extends State<AdminCoursesScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ✅ Add/Edit Course Dialog
  void _showCourseDialog({String? docId, Map<String, dynamic>? data}) {
    final TextEditingController nameController =
    TextEditingController(text: data?["name"] ?? "");
    final TextEditingController durationController =
    TextEditingController(text: data?["duration"] ?? "");
    final TextEditingController feeController =
    TextEditingController(text: data?["fee"] ?? "");
    final TextEditingController instructorController =
    TextEditingController(text: data?["instructor"] ?? "");
    DateTime? selectedDeadline =
    (data?["deadline"] != null && data?["deadline"] is Timestamp)
        ? (data!["deadline"] as Timestamp).toDate()
        : null;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            backgroundColor: const Color(0xFF7C3AED),
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: Text(
              docId == null ? "Add Course" : "Edit Course",
              style: const TextStyle(color: Colors.white),
            ),
            content: SingleChildScrollView(
              child: Column(
                children: [
                  _buildTextField(nameController, "Course Name"),
                  const SizedBox(height: 10),
                  _buildTextField(durationController, "Duration (e.g., 6 Months)"),
                  const SizedBox(height: 10),
                  _buildTextField(feeController, "Fee (PKR)", isNumber: true),
                  const SizedBox(height: 10),
                  _buildTextField(instructorController, "Instructor"),
                  const SizedBox(height: 10),

                  // ✅ Working Deadline Picker
                  InkWell(
                    onTap: () async {
                      FocusScope.of(context).unfocus(); // hide keyboard
                      final picked = await showDatePicker(
                        context: dialogContext, // ✅ use dialogContext, not local one
                        initialDate: selectedDeadline ?? DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2100),
                        builder: (context, child) {
                          return Theme(
                            data: ThemeData.light().copyWith(
                              colorScheme: const ColorScheme.light(
                                primary: Color(0xFF7C3AED),
                                onPrimary: Colors.white,
                                surface: Color(0xFFF3E8FF),
                                onSurface: Color(0xFF4C1D95),
                              ),
                              dialogBackgroundColor: Colors.white,
                            ),
                            child: child!,
                          );
                        },
                      );

                      if (picked != null) {
                        setState(() => selectedDeadline = picked);
                      }
                    },
                    child: Container(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white30),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            selectedDeadline == null
                                ? "Select Apply Deadline"
                                : "Deadline: ${DateFormat('dd MMM yyyy').format(selectedDeadline!)}",
                            style: const TextStyle(color: Colors.white70),
                          ),
                          const Icon(Icons.calendar_today,
                              color: Colors.white70, size: 20),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child:
                const Text("Cancel", style: TextStyle(color: Colors.white70)),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF7C3AED),
                ),
                onPressed: () async {
                  if (nameController.text.trim().isEmpty ||
                      durationController.text.trim().isEmpty ||
                      feeController.text.trim().isEmpty ||
                      instructorController.text.trim().isEmpty ||
                      selectedDeadline == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please fill all fields."),
                        backgroundColor: Colors.redAccent,
                      ),
                    );
                    return;
                  }

                  final courseData = {
                    "name": nameController.text.trim(),
                    "duration": durationController.text.trim(),
                    "fee": feeController.text.trim(),
                    "instructor": instructorController.text.trim(),
                    "deadline": Timestamp.fromDate(selectedDeadline!),
                    "createdAt": FieldValue.serverTimestamp(),
                  };

                  if (docId == null) {
                    await _firestore.collection("courses").add(courseData);
                  } else {
                    await _firestore
                        .collection("courses")
                        .doc(docId)
                        .update(courseData);
                  }

                  Navigator.pop(dialogContext);
                },
                child: Text(docId == null ? "Add" : "Update"),
              ),
            ],
          ),
        );
      },
    );
  }

  // ✅ Delete Course
  void _deleteCourse(String docId) async {
    await _firestore.collection("courses").doc(docId).delete();
  }

  // ✅ Custom Input Field
  Widget _buildTextField(TextEditingController controller, String hint,
      {bool isNumber = false}) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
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
        title: const Text("Manage Courses"),
        backgroundColor: const Color(0xFF7C3AED),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF7C3AED),
        onPressed: () => _showCourseDialog(),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestore
            .collection("courses")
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
                "No Courses Found",
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            );
          }

          final courses = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: courses.length,
            itemBuilder: (context, index) {
              final doc = courses[index];
              final data = doc.data() as Map<String, dynamic>;

              DateTime? deadline;
              if (data["deadline"] is Timestamp) {
                deadline = (data["deadline"] as Timestamp).toDate();
              }

              final isExpired = deadline != null && deadline.isBefore(DateTime.now());

              return Card(
                color: Colors.white.withOpacity(0.15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                margin: const EdgeInsets.only(bottom: 16),
                child: ListTile(
                  contentPadding:
                  const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  title: Text(
                    data["name"] ?? "Unnamed Course",
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text("Duration: ${data["duration"] ?? "N/A"}",
                          style: const TextStyle(color: Colors.white70)),
                      Text("Fee: ${data["fee"] ?? "N/A"} PKR",
                          style: const TextStyle(color: Colors.white70)),
                      Text("Instructor: ${data["instructor"] ?? "N/A"}",
                          style: const TextStyle(color: Colors.white70)),
                      if (deadline != null)
                        Text(
                          "Apply Before: ${DateFormat('dd MMM yyyy').format(deadline)}",
                          style: TextStyle(
                            color: isExpired
                                ? Colors.redAccent
                                : Colors.amberAccent,
                            fontSize: 13,
                          ),
                        ),
                    ],
                  ),
                  trailing: PopupMenuButton(
                    color: Colors.white,
                    onSelected: (value) {
                      if (value == "edit") {
                        _showCourseDialog(docId: doc.id, data: data);
                      } else if (value == "delete") {
                        _deleteCourse(doc.id);
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                          value: "edit", child: Text("Edit Course")),
                      const PopupMenuItem(
                          value: "delete", child: Text("Delete Course")),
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
