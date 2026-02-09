import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 🌸 Account Section
          const SectionTitle(title: "Account"),
          SettingsTile(
            icon: Icons.person_outline,
            title: "Profile",
            subtitle: "Edit your account info",
            onTap: () {},
          ),
          SettingsTile(
            icon: Icons.email_outlined,
            title: "Email",
            subtitle: "user@email.com",
            onTap: () {},
          ),

          const SizedBox(height: 24),
          const SectionTitle(title: "Preferences"),
          SettingsTile(
            icon: Icons.notifications_outlined,
            title: "Notifications",
            subtitle: "Manage push notifications",
            onTap: () {},
          ),
          SettingsTile(
            icon: Icons.dark_mode_outlined,
            title: "Appearance",
            subtitle: "Light / Dark mode (Design only)",
            onTap: () {},
          ),

          const SizedBox(height: 24),
          const SectionTitle(title: "Security"),
          SettingsTile(
            icon: Icons.lock_outline,
            title: "Privacy",
            subtitle: "Privacy settings",
            onTap: () {},
          ),

          const SizedBox(height: 24),
          const SectionTitle(title: "Other"),
          SettingsTile(
            icon: Icons.info_outline,
            title: "About",
            subtitle: "App version, info, etc.",
            onTap: () {},
          ),
          SettingsTile(
            icon: Icons.logout,
            title: "Logout",
            subtitle: "Sign out from your account",
            iconColor: Colors.redAccent,
            textColor: Colors.redAccent,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

// =========================
// Section Title Widget
// =========================
class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }
}

// =========================
// Settings Tile Widget
// =========================
class SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Color? iconColor;
  final Color? textColor;
  final VoidCallback? onTap;

  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.iconColor,
    this.textColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: iconColor ?? Colors.pinkAccent),
        title: Text(title, style: TextStyle(color: textColor ?? Colors.black)),
        subtitle: subtitle != null ? Text(subtitle!, style: const TextStyle(color: Colors.black54)) : null,
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
