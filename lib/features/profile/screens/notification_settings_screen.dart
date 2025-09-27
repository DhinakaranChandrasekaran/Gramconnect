import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  bool _complaintUpdates = true;
  bool _garbageReminders = true;
  bool _systemNotifications = true;
  bool _emailNotifications = false;
  bool _pushNotifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Notification Settings'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      Icons.notifications_outlined,
                      size: 48,
                      color: AppTheme.primaryColor,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Notification Preferences',
                      style: AppTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Customize how you receive notifications',
                      style: AppTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Notification Types
            const Text(
              'Notification Types',
              style: AppTheme.titleLarge,
            ),

            const SizedBox(height: 12),

            // Full width notification types card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              margin: EdgeInsets.zero,
              child: Column(
                children: [
                  _buildNotificationTile(
                    'Complaint Updates',
                    'Get notified when your complaint status changes',
                    Icons.assignment_outlined,
                    _complaintUpdates,
                        (value) => setState(() => _complaintUpdates = value),
                  ),
                  const Divider(height: 1),
                  _buildNotificationTile(
                    'Garbage Reminders',
                    'Reminders for garbage collection schedules',
                    Icons.delete_outline,
                    _garbageReminders,
                        (value) => setState(() => _garbageReminders = value),
                  ),
                  const Divider(height: 1),
                  _buildNotificationTile(
                    'System Notifications',
                    'Important system updates and announcements',
                    Icons.info_outline,
                    _systemNotifications,
                        (value) => setState(() => _systemNotifications = value),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Delivery Methods
            const Text(
              'Delivery Methods',
              style: AppTheme.titleLarge,
            ),

            const SizedBox(height: 12),

            // Full width delivery methods card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              margin: EdgeInsets.zero,
              child: Column(
                children: [
                  _buildNotificationTile(
                    'Push Notifications',
                    'Receive notifications on your device',
                    Icons.phone_android,
                    _pushNotifications,
                        (value) => setState(() => _pushNotifications = value),
                  ),
                  const Divider(height: 1),
                  _buildNotificationTile(
                    'Email Notifications',
                    'Receive notifications via email',
                    Icons.email_outlined,
                    _emailNotifications,
                        (value) => setState(() => _emailNotifications = value),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Save Button
            ElevatedButton(
              onPressed: _handleSaveSettings,
              child: const Text('Save Settings'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationTile(
      String title,
      String subtitle,
      IconData icon,
      bool value,
      Function(bool) onChanged,
      ) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primaryColor),
      title: Text(title, style: AppTheme.titleSmall),
      subtitle: Text(subtitle, style: AppTheme.bodySmall),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: AppTheme.primaryColor,
      ),
    );
  }

  void _handleSaveSettings() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Notification settings saved successfully!'),
        backgroundColor: AppTheme.primaryColor,
        duration: Duration(seconds: 10),
      ),
    );
    Navigator.pop(context);
  }
}