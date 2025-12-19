import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  bool _soundEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: const Color(0xFF6a11cb),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF6a11cb), Color(0xFF2575fc)],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildSettingCard(
              title: "General",
              children: [
                SwitchListTile(
                  title: const Text("Push Notifications"),
                  subtitle: const Text("Receive daily quiz reminders"),
                  value: _notificationsEnabled,
                  onChanged: (val) => setState(() => _notificationsEnabled = val),
                  secondary: const Icon(Icons.notifications_active, color: Color(0xFF6a11cb)),
                ),
                SwitchListTile(
                  title: const Text("Dark Mode"),
                  subtitle: const Text("Enable dark theme throughout the app"),
                  value: _darkModeEnabled,
                  onChanged: (val) => setState(() => _darkModeEnabled = val),
                  secondary: const Icon(Icons.dark_mode, color: Color(0xFF6a11cb)),
                ),
                 SwitchListTile(
                  title: const Text("Sound Effects"),
                  subtitle: const Text("Play sounds during quiz"),
                  value: _soundEnabled,
                  onChanged: (val) => setState(() => _soundEnabled = val),
                  secondary: const Icon(Icons.volume_up, color: Color(0xFF6a11cb)),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _buildSettingCard(
              title: "About",
              children: [
                 ListTile(
                  leading: const Icon(Icons.info, color: Color(0xFF6a11cb)),
                  title: const Text("Version"),
                  subtitle: const Text("1.0.0"),
                ),
                ListTile(
                  leading: const Icon(Icons.privacy_tip, color: Color(0xFF6a11cb)),
                  title: const Text("Privacy Policy"),
                  onTap: () {
                    // Navigate to privacy policy or show dialog
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Privacy Policy clicked")));
                  },
                ),
                 ListTile(
                  leading: const Icon(Icons.description, color: Color(0xFF6a11cb)),
                  title: const Text("Terms of Service"),
                  onTap: () {
                     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Terms of Service clicked")));
                  },
                ),
              ],
            ),
             const SizedBox(height: 20),
            Center(
              child: Text(
                "Made with ❤️ for Semester Project",
                style: TextStyle(color: Colors.white.withOpacity(0.8)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSettingCard({required String title, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Column(children: children),
        ),
      ],
    );
  }
}
