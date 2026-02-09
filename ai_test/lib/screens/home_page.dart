import 'dart:ui';
import 'package:flutter/material.dart';
import '/screens/chat_message_page.dart';
import '/screens/profile_page.dart';
import '/screens/notification_page.dart';
import '/screens/chat_history_page.dart';
import '/screens/settings_page.dart';
import '/screens/about_page.dart';
import '/screens/help_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '/screens/login_page.dart';



class ChooseAIPage extends StatefulWidget {
  const ChooseAIPage({super.key});

  @override
  State<ChooseAIPage> createState() => _ChooseAIPageState();
}

class _ChooseAIPageState extends State<ChooseAIPage> {
  User? currentUser;

  @override
  void initState() {
    super.initState();
    currentUser = FirebaseAuth.instance.currentUser;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🌸 Gradient Color
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFFFC1CC),
                    Colors.white,
                  ]
              ),
            ),
          ),

          Opacity(
            opacity: 0.3,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/white_hk_bg.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔹 Top Header
                    Row(
                      children: [
                        // Logo Image
                        SizedBox(
                          width: 42,
                          height: 42,
                          child: Image.asset(
                            'assets/images/logo.png',
                            fit: BoxFit.contain,
                          ),
                        ),

                        const SizedBox(width: 8), // Space between image and text

                        // Logo Name
                        const Text(
                          "HelloChat", // <-- Replace with your logo name
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                              color: Color(0xFFAD1457), // Or whatever color matches your theme
                          ),
                        ),

                        const Spacer(),

                        // ☰ MENU BUTTON
                        Builder(
                          builder: (context) => IconButton(
                            icon: const Icon(Icons.menu),
                            onPressed: () {
                              Scaffold.of(context).openEndDrawer();
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 36),

                    // 👋 WELCOME TEXT (Hero section)
                    Text(
                      "Hello, ${currentUser?.displayName ?? 'User'}!",
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Choose an AI assistant and start your conversation.",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),

                    const SizedBox(height: 32),

                    const Text(
                      "Your AI Assistants",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // 🔹 AI Grid
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 1,
                          children: [

                            HoverCard(
                              title: "Lawyer",
                              imagePath: "assets/images/bg_law.jpg",
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const ChatMessagePage(aiName: "Lawyer"),
                                  ),
                                );
                              },
                            ),

                            HoverCard(
                              title: "Chef",
                              imagePath: "assets/images/bg_chef.jpg",
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const ChatMessagePage(aiName: "Chef"),
                                  ),
                                );
                              },
                            ),

                            HoverCard(
                              title: "Teacher",
                              imagePath: "assets/images/bg_teach.jpg",
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const ChatMessagePage(aiName: "Teach"),
                                  ),
                                );
                              },
                            ),
                            HoverCard(
                              title: "Doctor",
                              imagePath: "assets/images/bg_doc.jpg",
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const ChatMessagePage(aiName: "Doctor"),
                                  ),
                                );
                              },
                            ),


                            HoverCard(
                              title: "Artist",
                              imagePath: "assets/images/bg_art.jpg",
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const ChatMessagePage(aiName: "Artist"),
                                  ),
                                );
                              },
                            ),

                            HoverCard(
                              title: "Web Developer",
                              imagePath: "assets/images/bg_web.jpg",
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const ChatMessagePage(aiName: "Web Developer"),
                                  ),
                                );
                              },
                            ),

                          ],

                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),

          ),
        ],
      ),

      endDrawer: Drawer(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            bottomLeft: Radius.circular(24),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // 👤 Drawer Header
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.pinkAccent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.person, color: Colors.white),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hello, ${currentUser?.displayName ?? currentUser?.email?.split('@')[0] ?? 'User'}",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          "Premium Account",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const Divider(),

              // 📂 Menu Items
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: const Text("Profile"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProfilePage(),
                    ),
                  );
                },
              ),

              ListTile(
                leading: const Icon(Icons.notifications_outlined),
                title: const Text("Notifications"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NotificationPage(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.history),
                title: const Text("Chat History"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ChatHistoryPage(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text("Settings"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SettingsPage(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: const Text("About"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AboutPage(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.question_mark),
                title: const Text("Help"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const HelpPage(),
                    ),
                  );
                },
              ),

              const Spacer(),

              // 🚪 Logout (Bottom)
              Padding(
                padding: const EdgeInsets.all(16),
                child: ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  tileColor: Colors.pink.withOpacity(0.1),
                  leading: const Icon(Icons.logout, color: Colors.pink),
                  title: const Text(
                    "Log out",
                    style: TextStyle(
                      color: Colors.pink,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () async {
                    Navigator.pop(context); // Close the drawer first
                    await FirebaseAuth.instance.signOut(); // Sign out from Firebase
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginScreen(), // Replace with your login page
                      ),
                    );
                  },

                ),
              ),
            ],
          ),
        ),
      ),


    );
  }
}

// ===============================
// Hover Card with Pink Shadow ✨
// ===============================
class HoverCard extends StatefulWidget {
  final String title;
  final String imagePath;
  final VoidCallback onTap;

  const HoverCard({
    super.key,
    required this.title,
    required this.imagePath,
    required this.onTap,
  });

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovering = true),
      onExit: (_) => setState(() => isHovering = false),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.pink.withOpacity(isHovering ? 0.35 : 0.25),
                blurRadius: isHovering ? 22 : 14,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              children: [
                // 🖼 Image Placeholder
                Image.asset(
                  widget.imagePath,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),

                // 🖤 Dark overlay (always visible)
                Container(
                  color: Colors.black.withOpacity(0.6),
                ),


                // 🌫 Hover Overlay
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 250),
                  opacity: isHovering ? 1 : 0,
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                    child: Container(
                      color: Colors.black.withOpacity(0.55),
                    ),
                  ),
                ),

                // 🧠 Title
                Center(
                  child: Text(
                    widget.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                      shadows: [
                        Shadow(
                          color: Colors.black54,
                          blurRadius: 8,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
