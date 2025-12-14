import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // 🧑 Profile picture
              const CircleAvatar(
                radius: 60,
                backgroundColor: Colors.blueAccent,
                child: Icon(
                  Icons.person,
                  size: 70,
                  color: Colors.white,
                ),
              ).animate().scale(duration: 600.ms),

              const SizedBox(height: 20),

              // 📛 Name
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.badge, color: Colors.blueAccent),
                  const SizedBox(width: 8),
                  Text(
                    'Name: ',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    'Ahmad Fajar', // You can make this dynamic later
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ).animate().fadeIn(duration: 400.ms),

              const SizedBox(height: 10),

              // 🧑‍🏫 Role
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.school, color: Colors.green),
                  const SizedBox(width: 8),
                  Text(
                    'Role: ',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    'Student',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.green[700],
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ).animate().fadeIn(duration: 400.ms, delay: 200.ms),

              const SizedBox(height: 40),

              // ⚙️ Settings Section
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Settings',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                ),
              ),

              const SizedBox(height: 10),

              // List of Settings (placeholder, disabled)
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    _buildSettingItem(
                      icon: Icons.lock,
                      title: 'Change Password',
                      subtitle: 'Update your account password',
                    ),
                    _buildDivider(),
                    _buildSettingItem(
                      icon: Icons.notifications,
                      title: 'Notifications',
                      subtitle: 'Manage learning reminders',
                    ),
                    _buildDivider(),
                    _buildSettingItem(
                      icon: Icons.language,
                      title: 'Language',
                      subtitle: 'Change app display language',
                    ),
                    _buildDivider(),
                    _buildSettingItem(
                      icon: Icons.help_outline,
                      title: 'Help & Support',
                      subtitle: 'Read app usage guide',
                    ),
                  ],
                ),
              ).animate().slideY(begin: 0.3, end: 0, duration: 600.ms),

              const SizedBox(height: 30),

              // Logout Button (still not functional)
              ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'This feature is not available yet 😄',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text(
                  'Log Out',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ).animate().fadeIn(duration: 600.ms, delay: 300.ms),
            ],
          ),
        ),
      ),
    );
  }

  // 🔧 Reusable setting item builder
  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      enabled: false, // disabled (not functional yet)
    );
  }

  Widget _buildDivider() {
    return const Divider(
        height: 1, color: Colors.grey, indent: 16, endIndent: 16);
  }
}
