import 'package:flutter/material.dart';

class CertificatesScreen extends StatelessWidget {
  const CertificatesScreen({super.key});

  // Sample certificate data
  final List<Map<String, String>> certificates = const [
    {
      "title": "Flutter Development",
      "date": "2025-08-10",
      "file": "flutter_certificate.pdf"
    },
    {
      "title": "Web Development",
      "date": "2025-07-22",
      "file": "web_certificate.pdf"
    },
    {
      "title": "Digital Marketing",
      "date": "2025-06-30",
      "file": "marketing_certificate.pdf"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7C3AED),
      appBar: AppBar(
        backgroundColor: const Color(0xFF7C3AED),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Padding(
          padding: const EdgeInsets.only(left: 64.0),
          child: const Text(
            "Certificates",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView.builder(
            itemCount: certificates.length,
            itemBuilder: (context, index) {
              final cert = certificates[index];
              return _buildCertificateCard(
                title: cert['title']!,
                date: cert['date']!,
                file: cert['file']!,
              );
            },
          ),
        ),
      ),
    );
  }

  // Certificate Card
  Widget _buildCertificateCard({
    required String title,
    required String date,
    required String file,
  }) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        title: Text(
          title,
          style: const TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          "Issued on $date",
          style: const TextStyle(color: Colors.black54),
        ),
        trailing: ElevatedButton(
          onPressed: () {
            // Handle download action
            // You can use url_launcher or any file downloader
            print("Downloading $file");
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.pinkAccent,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: const Text(
            "Download",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
