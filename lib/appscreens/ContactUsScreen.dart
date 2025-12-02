import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  // Launch URL in external browser
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7C3AED),
      appBar: AppBar(
        backgroundColor: const Color(0xFF7C3AED),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white), // White back arrow
        title: const Text(
          "Contact Us",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // WhatsApp
              _buildContactCard(
                imagePath: "assets/images/whatsapp.png",
                title: "WhatsApp",
                subtitle: "+92 300 1234567",
                onTap: () => _launchURL("https://wa.me/923001234567"),
              ),
              const SizedBox(height: 12),

              // Email
              _buildContactCard(
                imagePath: "assets/images/email.png",
                title: "Email",
                subtitle: "clickifyrmarketing@gmail.com",
                onTap: () => _launchURL("mailto:clickifyrmarketing@gmail.com"),
              ),
              const SizedBox(height: 12),

              // Phone
              _buildContactCard(
                imagePath: "assets/images/phone.png",
                title: "Phone",
                subtitle: "+92 300 1234567",
                onTap: () => _launchURL("tel:+923001234567"),
              ),
              const SizedBox(height: 12),

              // Office Location
              _buildContactCard(
                imagePath: "assets/images/location.png",
                title: "Office Location",
                subtitle: "Haripur, KPK / Lahore",
                onTap: () {
                  // Optional: launch maps
                },
              ),
              const SizedBox(height: 12),

              // Social Media
              Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildSocialIcon(
                          "assets/images/facebook.png",
                          "https://www.facebook.com/"),
                      _buildSocialIcon(
                          "assets/images/instagram.png", "https://instagram.com"),
                      _buildSocialIcon(
                          "assets/images/linkedin.png", "https://linkedin.com"),
                      _buildSocialIcon(
                          "assets/images/youtube.png", "https://youtube.com"),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Contact Form
              const Text(
                "Send us a message",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              _buildTextField("Full Name"),
              const SizedBox(height: 12),
              _buildTextField("Email"),
              const SizedBox(height: 12),
              _buildTextField("Message", maxLines: 5),
              const SizedBox(height: 20),

              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    foregroundColor: const Color(0xFF7C3AED),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    // Handle form submission
                  },
                  child: const Text(
                    "Submit",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Contact Card
  Widget _buildContactCard({
    required String imagePath,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: Colors.white, // Solid white
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          leading:
          Image.asset(imagePath, width: 30, height: 30, fit: BoxFit.contain),
          title: Text(title,
              style: const TextStyle(
                  color: Colors.black, fontWeight: FontWeight.bold)),
          subtitle: Text(subtitle, style: const TextStyle(color: Colors.black54)),
          trailing: const Icon(Icons.arrow_forward_ios,
              color: Colors.black54, size: 16),
        ),
      ),
    );
  }

  // Social Media Icon
  Widget _buildSocialIcon(String imagePath, String url) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _launchURL(url),
        borderRadius: BorderRadius.circular(8),
        child:
        Image.asset(imagePath, width: 40, height: 40, fit: BoxFit.contain),
      ),
    );
  }

  // Text Field
  Widget _buildTextField(String hint, {int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      style: const TextStyle(color: Colors.black), // Text color black
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.black54), // Hint color black54
        filled: true,
        fillColor: Colors.white, // Background white
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
