import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/settings_tile.dart';

/// Clean & Compact Settings Screen
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _locationPermissionEnabled = false;

  void _showAppearanceDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.paperBackground,
        title: const Text('Appearance & Theme'),
        content: const Text(
          'TripSync uses the Earthy Light design system by default.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showDefaultPreferencesDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.paperBackground,
        title: const Text('Default Trip Preferences'),
        content: const Text(
          'Default trip duration (e.g. 3 days) and default traveler count can be configured here.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.paperBackground,
        title: const Row(
          children: [
            Icon(Icons.explore, color: AppColors.terracotta),
            SizedBox(width: 8),
            Text('About TripSync'),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'TripSync 0.0.1',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 6),
            Text(
              'Smart Travel Planning and Trip Coordination App built with Flutter.',
              style: TextStyle(fontSize: 13, color: AppColors.mutedText),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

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
              _buildSectionHeader('Account'),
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
                      subtitle: 'View credentials & authentication info',
                      onTap: () {
                        Navigator.pushNamed(context, '/profile/account-details');
                      },
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.edit_outlined,
                      title: 'Edit Profile',
                      subtitle: 'Update display name, avatar & phone',
                      onTap: () {
                        Navigator.pushNamed(context, '/profile/edit');
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              // SECTION 2: APPLICATION PREFERENCES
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
                      icon: Icons.tune_outlined,
                      title: 'Default Trip Preferences',
                      subtitle: 'Default travel duration & companion count',
                      onTap: _showDefaultPreferencesDialog,
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.palette_outlined,
                      title: 'Appearance and Theme',
                      subtitle: 'Earthy Light theme (Default)',
                      onTap: _showAppearanceDialog,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              // SECTION 3: NOTIFICATIONS
              _buildSectionHeader('Notifications'),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.paperBackground,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borders),
                ),
                child: SwitchListTile(
                  value: _notificationsEnabled,
                  activeTrackColor: AppColors.terracotta,
                  secondary: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.forestGreen.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.notifications_none_outlined,
                      size: 20,
                      color: AppColors.forestGreen,
                    ),
                  ),
                  title: const Text(
                    'Trip Notifications',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.brownText,
                    ),
                  ),
                  subtitle: const Text(
                    'Receive trip updates & itinerary reminders',
                    style: TextStyle(fontSize: 12, color: AppColors.mutedText),
                  ),
                  onChanged: (val) {
                    setState(() {
                      _notificationsEnabled = val;
                    });
                  },
                ),
              ),
              const SizedBox(height: 22),

              // SECTION 4: PRIVACY & PERMISSIONS
              _buildSectionHeader('Privacy & Permissions'),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.paperBackground,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borders),
                ),
                child: SwitchListTile(
                  value: _locationPermissionEnabled,
                  activeTrackColor: AppColors.terracotta,
                  secondary: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.forestGreen.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.location_on_outlined,
                      size: 20,
                      color: AppColors.forestGreen,
                    ),
                  ),
                  title: const Text(
                    'Location Permission Controls',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.brownText,
                    ),
                  ),
                  subtitle: const Text(
                    'Required for live location sharing & map places',
                    style: TextStyle(fontSize: 12, color: AppColors.mutedText),
                  ),
                  onChanged: (val) {
                    setState(() {
                      _locationPermissionEnabled = val;
                    });
                  },
                ),
              ),
              const SizedBox(height: 22),

              // SECTION 5: SUPPORT & ABOUT
              _buildSectionHeader('Support and About'),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.paperBackground,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borders),
                ),
                child: SettingsTile(
                  icon: Icons.info_outline,
                  title: 'About TripSync',
                  subtitle: 'TripSync 0.0.1 • App information',
                  onTap: _showAboutDialog,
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
