import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E5F5),
      appBar: AppBar(
        title: const Text("About"),
        backgroundColor: const Color(0xFF8E24AA),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Column(
            children: const [
              SizedBox(height: 20),
              FlutterLogo(size: 100),
              SizedBox(height: 20),
              Text(
                "Welcome to Our App",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6A1B9A),
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Powered by Flutter & Firebase",
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            ],
          ),
          const SizedBox(height: 30),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            elevation: 4,
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Features",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF8E24AA),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text("• Secure user authentication"),
                  Text("• Beautiful UI with Material Design"),
                  Text("• Easy navigation between pages"),
                  Text("• Data stored safely using Firestore & API"),
                  SizedBox(height: 16),
                  Text(
                    "This app is developed as part of a learning project to demonstrate integration of Firebase services with Flutter for a smooth and modern mobile experience.",
                    style: TextStyle(height: 1.5),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
