import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'OtpVerificationScreen.dart';

class VerifyPhoneScreen extends StatefulWidget {
  final String phoneNumber;
  final String uid;

  const VerifyPhoneScreen({
    super.key,
    required this.phoneNumber,
    required this.uid,
  });

  @override
  State<VerifyPhoneScreen> createState() => _VerifyPhoneScreenState();
}

class _VerifyPhoneScreenState extends State<VerifyPhoneScreen> {
  late TextEditingController _phoneController;
  String updatedPhone = "";
  String countryCode = "+92"; // default Pakistan

  @override
  void initState() {
    super.initState();

    // Clean incoming number
    String rawPhone = widget.phoneNumber;
    if (rawPhone.startsWith("+92")) {
      rawPhone = rawPhone.replaceFirst("+92", "");
    }
    if (rawPhone.startsWith("0")) {
      rawPhone = rawPhone.substring(1);
    }

    _phoneController = TextEditingController(text: rawPhone);
    updatedPhone = "$countryCode$rawPhone"; // final cleaned phone with +92
  }

  Future<void> _sendOtp(BuildContext context, String phoneNumber) async {
    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: (PhoneAuthCredential credential) async {
        await FirebaseAuth.instance.currentUser?.linkWithCredential(credential);
      },
      verificationFailed: (e) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Error: ${e.message}")));
      },
      codeSent: (String verId, int? resendToken) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => OtpVerificationScreen(
              phoneNumber: phoneNumber,
              verificationId: verId,
            ),
          ),
        );
      },
      codeAutoRetrievalTimeout: (String verId) {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Verify your phone number",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            const Text(
              "We have sent you an SMS with a code to verify your number.",
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 30),

            // Phone field with country code selector
            IntlPhoneField(
              controller: _phoneController,
              initialCountryCode: 'PK',
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Phone Number",
              ),
              onChanged: (phone) {
                countryCode = phone.countryCode;
                updatedPhone = phone.completeNumber;
              },
            ),
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () => _sendOtp(context, updatedPhone),
                child: const Text(
                  "Next",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
