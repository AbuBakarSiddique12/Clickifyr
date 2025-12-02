import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fl_chart/fl_chart.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  int totalUsers = 0;
  int totalCourses = 0;
  int totalInternships = 0;
  int totalAnnouncements = 0;
  int totalCertificates = 0;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchCounts();
  }

  Future<void> fetchCounts() async {
    try {
      final usersSnapshot = await FirebaseFirestore.instance
          .collection("users")
          .where("role", isEqualTo: "user") // ✅ Only normal users
          .get();

      final coursesSnapshot =
      await FirebaseFirestore.instance.collection("courses").get();
      final internshipsSnapshot =
      await FirebaseFirestore.instance.collection("internships").get();
      final announcementsSnapshot =
      await FirebaseFirestore.instance.collection("announcements").get();
      final certificatesSnapshot =
      await FirebaseFirestore.instance.collection("certificates").get();

      setState(() {
        totalUsers = usersSnapshot.size;
        totalCourses = coursesSnapshot.size;
        totalInternships = internshipsSnapshot.size;
        totalAnnouncements = announcementsSnapshot.size;
        totalCertificates = certificatesSnapshot.size;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error loading analytics: $e")),
      );
    }
  }

  Widget _buildStatCard(String title, int count, IconData icon, Color color) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white,
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: color.withOpacity(0.15),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w500)),
                Text(
                  "$count",
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChart() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white,
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Overview Chart",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87)),
            const SizedBox(height: 20),
            SizedBox(
              height: 250,
              child: BarChart(
                BarChartData(
                  borderData: FlBorderData(show: false),
                  gridData: const FlGridData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: true, reservedSize: 40),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 50, // more space for rotated labels
                        getTitlesWidget: (value, meta) {
                          final style = const TextStyle(
                              color: Colors.black87, fontSize: 11);

                          String text = "";
                          switch (value.toInt()) {
                            case 0:
                              text = "Users";
                              break;
                            case 1:
                              text = "Courses";
                              break;
                            case 2:
                              text = "Internships";
                              break;
                            case 3:
                              text = "Announcements";
                              break;
                            case 4:
                              text = "Certificates";
                              break;
                          }

                          return SideTitleWidget(
                            axisSide: meta.axisSide,
                            space: 8,
                            child: Transform.rotate(
                              angle: -0.5, // -30 degree tilt
                              child: Text(text, style: style),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  barGroups: [
                    BarChartGroupData(x: 0, barRods: [
                      BarChartRodData(
                          toY: totalUsers.toDouble(), color: Colors.blue)
                    ]),
                    BarChartGroupData(x: 1, barRods: [
                      BarChartRodData(
                          toY: totalCourses.toDouble(), color: Colors.green)
                    ]),
                    BarChartGroupData(x: 2, barRods: [
                      BarChartRodData(
                          toY: totalInternships.toDouble(),
                          color: Colors.orange)
                    ]),
                    BarChartGroupData(x: 3, barRods: [
                      BarChartRodData(
                          toY: totalAnnouncements.toDouble(),
                          color: Colors.purple)
                    ]),
                    BarChartGroupData(x: 4, barRods: [
                      BarChartRodData(
                          toY: totalCertificates.toDouble(),
                          color: Colors.redAccent)
                    ]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7C3AED),
      appBar: AppBar(
        backgroundColor: const Color(0xFF7C3AED),
        elevation: 0,
        title: const Text(
          "Analytics",
          style: TextStyle(
            color: Colors.white,   // 🔹 Change this to your desired color
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white), // back button color
      ),
      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(color: Colors.white),
      )
          : Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildStatCard(
                  "Total Users", totalUsers, Icons.person, Colors.blue),
              _buildStatCard("Total Courses", totalCourses,
                  Icons.menu_book, Colors.green),
              _buildStatCard("Internships", totalInternships,
                  Icons.work, Colors.orange),
              _buildStatCard("Announcements", totalAnnouncements,
                  Icons.campaign, Colors.purple),
              _buildStatCard("Certificates", totalCertificates,
                  Icons.card_membership, Colors.redAccent),
              const SizedBox(height: 20),
              _buildChart(),
            ],
          ),
        ),
      ),
    );
  }
}
