import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 🌸 App Logo
            SizedBox(
              width: 120,
              height: 120,
              child: Image.asset('assets/images/logo.png'),
            ),
            const SizedBox(height: 20),

            // 📝 App Name
            const Text(
              "Hello Chat",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),

            // 🏷 Version
            const Text(
              "Version 1.0.0",
              style: TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 20),

            // ✨ Short Description
            const Text(
              "Hello Chat is an AI-powered chat app designed to make your conversations fun and engaging. "
                  "Connect with different AI assistants like Doctors, Lawyers, Chefs, and more!",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
            const Spacer(),

            // 👩‍💻 Developer / Credits
            Column(
              children: const [
                Text(
                  "Developed by Ashley Eunice V. Cruz & Ranzie Kirth Cahulugan",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "© 2026 Hello Chat. All rights reserved.",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black38,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
