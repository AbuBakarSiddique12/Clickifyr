import 'package:flutter/material.dart';
import 'VerifyPhoneScreen.dart';

class PhoneCheckScreen extends StatelessWidget {
  final String phoneNumber;
  final String uid;

  const PhoneCheckScreen({super.key, required this.phoneNumber, required this.uid});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Confirm Phone")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Your phone number is:",
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            Text(phoneNumber,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => VerifyPhoneScreen(
                      phoneNumber: phoneNumber,
                      uid: uid,
                    ),
                  ),
                );
              },
              child: const Text("Verify this number"),
            ),
          ],
        ),
      ),
    );
  }
}
