import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/settings_tile.dart';

/// Account Details Screen (Prepared for Supabase Authentication)
class AccountDetailsScreen extends StatelessWidget {
  const AccountDetailsScreen({super.key});

  void _showPasswordResetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.paperBackground,
        title: const Row(
          children: [
            Icon(Icons.lock_reset_outlined, color: AppColors.terracotta),
            SizedBox(width: 8),
            Text('Password Reset'),
          ],
        ),
        content: const Text(
          'A password reset link can be sent to your registered email address once Supabase Authentication is connected.',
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

  void _showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.paperBackground,
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: AppColors.errorRed),
            SizedBox(width: 8),
            Text('Delete Account'),
          ],
        ),
        content: const Text(
          'Account deletion will permanently remove your profile, trips, and itinerary data from PostgreSQL. This feature will be active when Supabase is connected.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Account deletion requested (Pending Supabase backend)'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.errorRed,
            ),
            child: const Text('Understand & Confirm'),
          ),
        ],
      ),
    );
  }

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
              // User Header Summary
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
                      radius: 26,
                      backgroundColor: AppColors.forestGreen,
                      child: const Icon(
                        Icons.verified_user_outlined,
                        size: 26,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Authenticated User',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.brownText,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'user@example.com',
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
                'Account Credentials',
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
                        'Pending Supabase Auth',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.mutedText,
                        ),
                      ),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.email_outlined, color: AppColors.brownText),
                      title: Text('Email Address', style: TextStyle(fontSize: 14)),
                      trailing: Text(
                        'user@example.com',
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
                        'Pending Registration',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.mutedText,
                        ),
                      ),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.security_outlined, color: AppColors.brownText),
                      title: Text('Auth Provider', style: TextStyle(fontSize: 14)),
                      trailing: Text(
                        'Supabase Auth',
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

              // Account Actions Card
              const Text(
                'Account Actions',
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
                      title: 'Edit Profile Details',
                      subtitle: 'Update display name, avatar & phone',
                      onTap: () {
                        Navigator.pushNamed(context, '/profile/edit');
                      },
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.mark_email_read_outlined,
                      title: 'Change Email Address',
                      subtitle: 'Update primary authentication email',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Email change requires Supabase Auth connection'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.lock_reset_outlined,
                      title: 'Send Password Reset Email',
                      subtitle: 'Request password recovery via email',
                      onTap: () => _showPasswordResetDialog(context),
                    ),
                    const Divider(),
                    SettingsTile(
                      icon: Icons.delete_forever_outlined,
                      iconColor: AppColors.errorRed,
                      textColor: AppColors.errorRed,
                      title: 'Delete Account',
                      subtitle: 'Permanently remove account and data',
                      onTap: () => _showDeleteAccountDialog(context),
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
