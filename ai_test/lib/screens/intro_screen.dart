import 'dart:async';
import 'package:flutter/material.dart';
import '../screens/register_page.dart';
import '/screens/logo_animation.dart';
import 'package:firebase_auth/firebase_auth.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final String fullText = "HelloChat";
  String displayedText = "";
  int charIndex = 0;

  bool showContent = false;

  @override
  void initState() {
    super.initState();
    _checkIfLoggedIn();
  }

  void _checkIfLoggedIn() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      // ✅ User already logged in → skip intro
      await Future.delayed(const Duration(milliseconds: 300));

      if (!mounted) return;

      Navigator.pushReplacementNamed(context, '/home');
    } else {
      // ❌ Not logged in → play intro normally
      _startTyping();
    }
  }


  void _startTyping() {
    Timer.periodic(const Duration(milliseconds: 150), (timer) {
      if (charIndex < fullText.length) {
        setState(() {
          displayedText += fullText[charIndex];
          charIndex++;
        });
      } else {
        timer.cancel();

        // Delay before showing content
        Future.delayed(const Duration(milliseconds: 400), () {
          setState(() {
            showContent = true;
          });
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🌸 Gradient background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFFFC1CC),
                  Colors.white,
                ],
              ),
            ),
          ),

          // 🍓 Background pattern
          Opacity(
            opacity: 0.1,
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/hello_kittybg.png'),
                  repeat: ImageRepeat.repeat,
                ),
              ),
            ),
          ),

          // 🌷 Main content
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SparkleIcon(),
              const SizedBox(height: 20),

              // ⌨️ Typing Text
              Text(
                displayedText,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFAD1457),
                ),
              ),

              const SizedBox(height: 12),

              // ✨ Fade-in content
              AnimatedOpacity(
                opacity: showContent ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeInOut,
                child: Column(
                  children: [
                    const Text(
                      'Your Multi-Persona AI Assistant',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),

                    const SizedBox(height: 50),

                    SizedBox(
                      width: 220,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                              const RegisterScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: const Color(0xFFAD1457),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          'Get Started',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Already have an account? ',
                          style: TextStyle(color: Colors.black54),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/login');
                          },
                          child: const Text(
                            'Sign in',
                            style: TextStyle(
                              color: Color(0xFFAD1457),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}