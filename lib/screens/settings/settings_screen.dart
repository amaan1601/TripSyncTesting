import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/settings_tile.dart';

/// Settings Home Screen
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SECTION 1: ACCOUNT
              _buildSectionHeader('Account Settings'),
              const SizedBox(height: 8),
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
                      subtitle: 'Email, ID & authentication info',
                      onTap: () {
                        Navigator.pushNamed(context, '/profile/account-details');
                      },
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.edit_outlined,
                      title: 'Edit Profile',
                      subtitle: 'Full name, phone & display avatar',
                      onTap: () {
                        Navigator.pushNamed(context, '/profile/edit');
                      },
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.lock_outline,
                      title: 'Change Password',
                      subtitle: 'Update your security credentials',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Change Password Screen (Stage 2)'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // SECTION 2: PREFERENCES
              _buildSectionHeader('Application Preferences'),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.paperBackground,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borders),
                ),
                child: Column(
                  children: [
                    SettingsTile(
                      icon: Icons.palette_outlined,
                      title: 'Appearance & Theme',
                      subtitle: 'Earthy Light (Active default)',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Appearance Settings (Stage 2)'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.language_outlined,
                      title: 'Language',
                      subtitle: 'English (US)',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Language Settings (Stage 2)'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.tune_outlined,
                      title: 'Default Trip Preferences',
                      subtitle: 'Default travel duration & companion count',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Default Trip Preferences (Stage 2)'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // SECTION 3: NOTIFICATIONS
              _buildSectionHeader('Notifications'),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.paperBackground,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borders),
                ),
                child: Column(
                  children: [
                    SettingsTile(
                      icon: Icons.notifications_none_outlined,
                      title: 'Notification Preferences',
                      subtitle: 'Trip alerts, reminders & updates',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Notification Preferences (Stage 2)'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // SECTION 4: PRIVACY & SECURITY
              _buildSectionHeader('Privacy & Security'),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.paperBackground,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borders),
                ),
                child: Column(
                  children: [
                    SettingsTile(
                      icon: Icons.location_on_outlined,
                      title: 'Location Permissions',
                      subtitle: 'Map & destination permission controls',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Location Permissions (Stage 3)'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.security_outlined,
                      title: 'Privacy Information',
                      subtitle: 'How TripSync handles your data',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Privacy Information (Stage 3)'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.storage_outlined,
                      title: 'Data & Account Management',
                      subtitle: 'Cache, offline storage & export options',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Data Management (Stage 3)'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // SECTION 5: SUPPORT & ABOUT
              _buildSectionHeader('Support & About'),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.paperBackground,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borders),
                ),
                child: Column(
                  children: [
                    SettingsTile(
                      icon: Icons.help_outline,
                      title: 'Help Centre & FAQs',
                      subtitle: 'Guides, answers & trip planning tips',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Help Centre (Stage 4)'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.support_agent_outlined,
                      title: 'Contact Support',
                      subtitle: 'Reach out to the TripSync team',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Contact Support (Stage 4)'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.info_outline,
                      title: 'About TripSync',
                      subtitle: 'Version 1.0.0 • Earthy Design System',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('About TripSync (Stage 4)'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.brownText,
      ),
    );
  }
}
