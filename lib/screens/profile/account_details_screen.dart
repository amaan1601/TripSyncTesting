import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/settings_tile.dart';

/// Account Details Screen (Read-only account summary and security shortcuts)
class AccountDetailsScreen extends StatelessWidget {
  const AccountDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account Details'),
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
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: AppColors.forestGreen,
                      child: const Icon(
                        Icons.verified_user_outlined,
                        size: 28,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Alex Morgan',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.brownText,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'alex.morgan@example.com',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.mutedText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Account Information Card
              const Text(
                'Account Information',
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
                child: const Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.badge_outlined, color: AppColors.brownText),
                      title: Text('Account ID', style: TextStyle(fontSize: 14)),
                      trailing: Text(
                        'TS-8849201',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: AppColors.brownText,
                        ),
                      ),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.email_outlined, color: AppColors.brownText),
                      title: Text('Email Address', style: TextStyle(fontSize: 14)),
                      trailing: Text(
                        'alex.morgan@example.com',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.brownText,
                        ),
                      ),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.calendar_today_outlined, color: AppColors.brownText),
                      title: Text('Member Since', style: TextStyle(fontSize: 14)),
                      trailing: Text(
                        'October 12, 2025',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.brownText,
                        ),
                      ),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.security_outlined, color: AppColors.brownText),
                      title: Text('Authentication', style: TextStyle(fontSize: 14)),
                      trailing: Text(
                        'Email & Password',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.brownText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Security & Management Actions Card
              const Text(
                'Security Actions',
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
                      icon: Icons.edit_outlined,
                      title: 'Edit Profile Information',
                      subtitle: 'Update full name, phone & display photo',
                      onTap: () {
                        Navigator.pushNamed(context, '/profile/edit');
                      },
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.mark_email_read_outlined,
                      title: 'Change Email Address',
                      subtitle: 'Update primary account email',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Change Email Screen (Stage 2)'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.lock_reset_outlined,
                      title: 'Change Password',
                      subtitle: 'Update account password',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Change Password Screen (Stage 2)'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.delete_forever_outlined,
                      iconColor: AppColors.errorRed,
                      textColor: AppColors.errorRed,
                      title: 'Delete Account',
                      subtitle: 'Permanently remove account and data',
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            backgroundColor: AppColors.paperBackground,
                            title: const Row(
                              children: [
                                Icon(Icons.warning_amber_rounded,
                                    color: AppColors.errorRed),
                                SizedBox(width: 8),
                                Text('Delete Account'),
                              ],
                            ),
                            content: const Text(
                              'Account deletion is permanent. This is a prototype action and will not delete your data.',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Cancel'),
                              ),
                              ElevatedButton(
                                onPressed: () => Navigator.pop(context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.errorRed,
                                ),
                                child: const Text('Delete Account'),
                              ),
                            ],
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
}
