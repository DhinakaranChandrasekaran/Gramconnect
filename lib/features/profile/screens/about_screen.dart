import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('About'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // App Info Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.location_city,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'GramConnect',
                      style: AppTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Version 1.0.0',
                      style: AppTheme.bodyMedium.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Empowering villages with digital solutions for civic issues and community management',
                      style: AppTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Features
            const Text(
              'Features',
              style: AppTheme.titleLarge,
            ),

            const SizedBox(height: 12),

            Card(
              child: Column(
                children: [
                  _buildFeatureTile(
                    'Report Civic Issues',
                    'Submit complaints with photos and live location',
                    Icons.report_problem_outlined,
                  ),
                  const Divider(height: 1),
                  _buildFeatureTile(
                    'Track Complaints',
                    'Monitor status and send reminders',
                    Icons.track_changes,
                  ),
                  const Divider(height: 1),
                  _buildFeatureTile(
                    'Garbage Schedules',
                    'View collection schedules and report missed pickups',
                    Icons.delete_outline,
                  ),
                  const Divider(height: 1),
                  _buildFeatureTile(
                    'Real-time Notifications',
                    'Get instant updates on complaint status',
                    Icons.notifications_outlined,
                  ),
                  const Divider(height: 1),
                  _buildFeatureTile(
                    'Offline Support',
                    'Works even without internet connection',
                    Icons.offline_bolt_outlined,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Developer Info
            const Text(
              'Developer Information',
              style: AppTheme.titleLarge,
            ),

            const SizedBox(height: 12),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Developed by GramConnect Team',
                      style: AppTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Built with Flutter & Spring Boot',
                      style: AppTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '© 2024 GramConnect. All rights reserved.',
                      style: AppTheme.bodySmall.copyWith(
                        color: AppTheme.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Legal
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.description_outlined, color: AppTheme.primaryColor),
                    title: const Text('Terms of Service'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Terms of Service coming soon!'),
                          backgroundColor: AppTheme.primaryColor,
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.privacy_tip_outlined, color: AppTheme.primaryColor),
                    title: const Text('Privacy Policy'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Privacy Policy coming soon!'),
                          backgroundColor: AppTheme.primaryColor,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureTile(String title, String subtitle, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primaryColor),
      title: Text(title, style: AppTheme.titleSmall),
      subtitle: Text(subtitle, style: AppTheme.bodySmall),
    );
  }
}