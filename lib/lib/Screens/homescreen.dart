import 'package:flutter/material.dart';
import '../services/auth_services.dart';
import 'catageries_screen.dart';
import 'profile_screen.dart';
import 'leaderboard_screen.dart';
import 'leaderboard_screen.dart';
import 'welcome_screen.dart';
import 'settings_screen.dart';
import 'admin_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthService _authService = AuthService();
  int _selectedIndex = 0;

  static const List<Widget> _screens = [CategoriesScreen(), LeaderboardScreen(), ProfileScreen()];
  static const List<String> _titles = ["Quiz Categories", 'Leaderboard', 'Profile'];

  void _onItemTapped(int index) => setState(() => _selectedIndex = index);

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
              await _authService.logout();
              if (mounted) Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const WelcomeScreen()), (route) => false);
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex]), backgroundColor: const Color(0xFF6a11cb)),
      drawer: Drawer(
        child: Container(
          decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF6a11cb), Color(0xFF2575fc)])),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(width: 80, height: 80, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white), child: const Icon(Icons.person, size: 40, color: Color(0xFF6a11cb))),
                    const SizedBox(height: 10),
                    Text(_authService.currentUserName ?? 'User', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              ListTile(leading: const Icon(Icons.category, color: Colors.white70), title: const Text('Categories', style: TextStyle(color: Colors.white70)), onTap: () { Navigator.pop(context); _onItemTapped(0); }),
              ListTile(leading: const Icon(Icons.leaderboard, color: Colors.white70), title: const Text('Leaderboard', style: TextStyle(color: Colors.white70)), onTap: () { Navigator.pop(context); _onItemTapped(1); }),
              ListTile(leading: const Icon(Icons.person, color: Colors.white70), title: const Text('Profile', style: TextStyle(color: Colors.white70)), onTap: () { Navigator.pop(context); _onItemTapped(2); }),
              const Divider(color: Colors.white30),
              ListTile(
                leading: const Icon(Icons.settings, color: Colors.white70),
                title: const Text('Settings', style: TextStyle(color: Colors.white70)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen()));
                },
              ),
              ListTile(
                leading: const Icon(Icons.admin_panel_settings, color: Colors.white70),
                title: const Text('Admin Panel', style: TextStyle(color: Colors.white70)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const AdminScreen()));
                },
              ),
              const Divider(color: Colors.white30),
              ListTile(leading: const Icon(Icons.logout, color: Colors.redAccent), title: const Text('Logout', style: TextStyle(color: Colors.redAccent)), onTap: () { Navigator.pop(context); _logout(); }),
            ],
          ),
        ),
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: const Color(0xFF6a11cb),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Categories'),
          BottomNavigationBarItem(icon: Icon(Icons.leaderboard), label: 'Leaderboard'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}