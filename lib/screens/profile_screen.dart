// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Profile', style: AppTextStyles.heading2),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Profile Header
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: AppColors.primary.withOpacity(0.2),
                    child: const Icon(Icons.person, size: 50, color: AppColors.primary),
                  ),
                  const SizedBox(height: 16),
                  Text('Ahsan Habib', style: AppTextStyles.heading1.copyWith(fontSize: 24)),
                  Text('Level 5 Achiever', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary)),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Stats Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildProfileStat('15', 'Days Active'),
                Container(height: 40, width: 1, color: Colors.grey.shade300),
                _buildProfileStat('85', 'Total Tasks'),
                Container(height: 40, width: 1, color: Colors.grey.shade300),
                _buildProfileStat('12', 'Best Streak'),
              ],
            ),
            const SizedBox(height: 32),

            // Settings List
            _buildSettingsTile(Icons.notifications_outlined, 'Notifications'),
            _buildSettingsTile(Icons.dark_mode_outlined, 'Appearance'),
            _buildSettingsTile(Icons.language_outlined, 'Language'),
            _buildSettingsTile(Icons.security_outlined, 'Data & Privacy'),
            _buildSettingsTile(Icons.help_outline, 'Help & Support'),
            const SizedBox(height: 24),

            // Logout Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.error,
                  side: const BorderSide(color: AppColors.error),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Logout', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable widget for Profile Stats
  Widget _buildProfileStat(String value, String label) {
    return Column(
      children: [
        Text(value, style: AppTextStyles.heading2),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }

  // Reusable widget for Settings Menu
  Widget _buildSettingsTile(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: const BoxDecoration(color: AppColors.background, shape: BoxShape.circle),
          child: Icon(icon, color: AppColors.textDark, size: 20),
        ),
        title: Text(title, style: AppTextStyles.bodyLarge),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textLight),
        onTap: () {},
      ),
    );
  }
}