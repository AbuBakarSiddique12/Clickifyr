import 'package:flutter/material.dart';
// import your HomeScreen file here
import 'HomeScreen.dart'; // 👈 yahan apna Home screen ka path dalna

class DigitalServicesScreen extends StatelessWidget {
  final List<Map<String, dynamic>> services = [
    {
      "title": "Graphic Designing",
      "description": "Logos, posters, and social media designs.",
      "tools": "Photoshop, Illustrator, Canva",
      "icon": Icons.brush,
    },
    {
      "title": "Video Editing",
      "description": "Reels, ads, intros & outros.",
      "tools": "Premiere Pro, After Effects, CapCut",
      "icon": Icons.video_collection,
    },
    {
      "title": "Content Writing",
      "description": "Blogs, product descriptions, ad copy.",
      "tools": "MS Word, Grammarly, SEO tools",
      "icon": Icons.edit_note,
    },
    {
      "title": "Social Media Management",
      "description": "Strategy, posting, engagement.",
      "tools": "Hootsuite, Buffer, Meta Business Suite",
      "icon": Icons.share,
    },
    {
      "title": "SEO & Paid Ads",
      "description": "Google & Facebook ads, search ranking.",
      "tools": "Google Ads, SEMrush, Meta Ads Manager",
      "icon": Icons.trending_up,
    },
    {
      "title": "Web & App Development",
      "description": "Responsive websites and mobile apps.",
      "tools": "Flutter, React, Node.js",
      "icon": Icons.web,
    },
    {
      "title": "UI/UX Design",
      "description": "User-focused wireframes and designs.",
      "tools": "Figma, Adobe XD, Sketch",
      "icon": Icons.design_services,
    },
    {
      "title": "Office Automation & Tech Support",
      "description": "Automation tools, troubleshooting & support.",
      "tools": "MS Office, Zapier, Power BI",
      "icon": Icons.support_agent,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7C3AED),
      appBar: AppBar(
        title: const Text(
          "Digital Services",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF7C3AED),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white), // back arrow white
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(
          itemCount: services.length,
          itemBuilder: (context, index) {
            final service = services[index];
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          service["icon"],
                          size: 35,
                          color: const Color(0xFF7C3AED),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            service["title"],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      service["description"],
                      style: const TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Tools: ${service["tools"]}",
                      style: const TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      height: 100,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        "Portfolio Samples (Coming Soon)",
                        style: TextStyle(fontSize: 13, color: Colors.black54),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent, // changed button color
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Request for ${service["title"]} sent!"),
                            ),
                          );
                        },
                        child: const Text(
                          "Request a Quote",
                          style: TextStyle(color: Colors.white), // text color white
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
