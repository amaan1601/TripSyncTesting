import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/settings_tile.dart';

/// User Profile Screen (Main Tab)
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _fullName = 'Alex Morgan';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile & Account'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: AppColors.brownText),
            tooltip: 'Settings',
            onPressed: () {
              Navigator.pushNamed(context, '/settings');
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Card Header
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.paperBackground,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.borders),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.brownText.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 32,
                          backgroundColor: AppColors.terracotta,
                          child: const Text(
                            'AM',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _fullName,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.brownText,
                                ),
                              ),
                              const SizedBox(height: 2),
                              const Text(
                                'alex.morgan@example.com',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppColors.mutedText,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 3),
                                decoration: BoxDecoration(
                                  color: AppColors.sand.withValues(alpha: 0.5),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  '✈️ Pro Explorer',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.brownText,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    PrimaryButton(
                      text: 'Edit Profile',
                      isOutlined: true,
                      height: 40,
                      icon: Icons.edit_outlined,
                      onPressed: () async {
                        final result =
                            await Navigator.pushNamed(context, '/profile/edit');
                        if (result is Map && result.containsKey('fullName')) {
                          setState(() {
                            _fullName = result['fullName'];
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Trip Statistics Summary Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.forestGreen,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem('3', 'Active Trips'),
                    Container(height: 30, width: 1, color: AppColors.borders.withValues(alpha: 0.3)),
                    _buildStatItem('12', 'Destinations'),
                    Container(height: 30, width: 1, color: AppColors.borders.withValues(alpha: 0.3)),
                    _buildStatItem('2', 'Groups'),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Account & App Settings Shortcuts Card
              const Text(
                'Account & Preferences',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.brownText,
                ),
              ),
              const SizedBox(height: 12),

              Container(
                decoration: BoxDecoration(
                  color: AppColors.paperBackground,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borders),
                ),
                child: Column(
                  children: [
                    SettingsTile(
                      icon: Icons.person_outline,
                      title: 'Account Details',
                      subtitle: 'View credentials, email & membership info',
                      onTap: () {
                        Navigator.pushNamed(context, '/profile/account-details');
                      },
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.settings_outlined,
                      title: 'Settings & Preferences',
                      subtitle: 'Theme, notifications, privacy & options',
                      onTap: () {
                        Navigator.pushNamed(context, '/settings');
                      },
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.help_outline,
                      title: 'Help & Support',
                      subtitle: 'FAQs, guides & support chat',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Help Centre & Support (Stage 4)'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Logout Button
              PrimaryButton(
                text: 'Log Out',
                isOutlined: true,
                icon: Icons.logout_outlined,
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      backgroundColor: AppColors.paperBackground,
                      title: const Text('Log Out'),
                      content: const Text(
                        'Are you sure you want to log out of TripSync?',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.of(context)
                                .pushNamedAndRemoveUntil('/login', (route) => false);
                          },
                          child: const Text('Log Out'),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: AppColors.white.withValues(alpha: 0.8),
          ),
        ),
      ],
    );
  }
}
