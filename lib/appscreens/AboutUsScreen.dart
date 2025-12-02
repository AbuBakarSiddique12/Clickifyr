import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7C3AED),
      appBar: AppBar(
        title: const Text(
          "About Us",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF7C3AED),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Mission & Vision
            const Text(
              "Mission & Vision",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: const Text(
                  "Our mission is to empower individuals through quality education and digital skills training. "
                      "Our vision is to become the leading platform for learning and career opportunities in the digital era.",
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // CEO Message
            const Text(
              "CEO Hamza Shoukat's Message",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: const Text(
                  "“At Clickifyr, we believe in unlocking the true potential of every individual. "
                      "Our goal is to provide hands-on training, real-world projects, and mentorship that truly makes a difference in your career journey.”",
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Team Members
            const Text(
              "Team Members & Roles",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Column(
              children: const [
                _TeamCard(name: "Ayesha Mehmood", role: "Head of Digital"),
                _TeamCard(name: "Syed Naqeeb", role: "Cybersecurity"),
                _TeamCard(name: "Khurram", role: "Office Automation"),
                _TeamCard(name: "Fatima", role: "Social Media Manager"),
                _TeamCard(name: "Shahmeer", role: "Web Developer"),
              ],
            ),

            const SizedBox(height: 20),

            // Company Journey & Milestones
            const Text(
              "Company Journey & Milestones",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    _MilestoneItem(year: "2022", description: "Clickifyr Founded"),
                    _MilestoneItem(year: "2023", description: "First 1000 students enrolled"),
                    _MilestoneItem(year: "2024", description: "Expanded to digital services & internships"),
                    _MilestoneItem(year: "2025", description: "Reached over 5000 learners globally"),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

// Team Member Card
class _TeamCard extends StatelessWidget {
  final String name;
  final String role;

  const _TeamCard({required this.name, required this.role});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text(name),
        subtitle: Text(role),
      ),
    );
  }
}

// Milestone Item
class _MilestoneItem extends StatelessWidget {
  final String year;
  final String description;

  const _MilestoneItem({required this.year, required this.description});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(
            year,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.deepPurple),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              description,
              style: const TextStyle(color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
