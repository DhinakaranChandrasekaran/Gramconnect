import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class AdminSettingsScreen extends StatefulWidget {
  const AdminSettingsScreen({super.key});

  @override
  State<AdminSettingsScreen> createState() => _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends State<AdminSettingsScreen> {
  bool _autoAssignComplaints = true;
  bool _emailNotifications = true;
  bool _smsNotifications = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('GramConnect'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/notifications');
            },
            icon: const Icon(
              Icons.notifications_outlined,
              color: Colors.white,
              size: 28,
            ),
          ),
        ],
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
                      Icons.settings_outlined,
                      size: 48,
                      color: AppTheme.primaryColor,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Admin Settings',
                      style: AppTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Manage administrative preferences and configurations',
                      style: AppTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // System Settings
            const Text(
              'System Settings',
              style: AppTheme.titleLarge,
            ),

            const SizedBox(height: 12),

            Card(
              child: Column(
                children: [
                  _buildSettingTile(
                    'Auto-assign Complaints',
                    'Automatically assign new complaints to admins',
                    Icons.auto_awesome,
                    _autoAssignComplaints,
                        (value) {
                      setState(() {
                        _autoAssignComplaints = value;
                      });
                      _saveSettings();
                    },
                  ),
                  const Divider(height: 1),
                  _buildSettingTile(
                    'Email Notifications',
                    'Send email notifications for new complaints',
                    Icons.email_outlined,
                    _emailNotifications,
                        (value) {
                      setState(() {
                        _emailNotifications = value;
                      });
                      _saveSettings();
                    },
                  ),
                  const Divider(height: 1),
                  _buildSettingTile(
                    'SMS Notifications',
                    'Send SMS notifications for urgent issues',
                    Icons.sms_outlined,
                    _smsNotifications,
                        (value) {
                      setState(() {
                        _smsNotifications = value;
                      });
                      _saveSettings();
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Regional Settings
            const Text(
              'Regional Settings',
              style: AppTheme.titleLarge,
            ),

            const SizedBox(height: 12),

            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.location_on_outlined, color: AppTheme.primaryColor),
                    title: const Text('Default Region'),
                    subtitle: const Text('Chennai District'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      _showRegionDialog();
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.language_outlined, color: AppTheme.primaryColor),
                    title: const Text('Default Language'),
                    subtitle: const Text('English'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      _showLanguageDialog();
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Data Management
            const Text(
              'Data Management',
              style: AppTheme.titleLarge,
            ),

            const SizedBox(height: 12),

            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.backup_outlined, color: AppTheme.primaryColor),
                    title: const Text('Backup Data'),
                    subtitle: const Text('Create system backup'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      _showBackupDialog(context);
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.download_outlined, color: AppTheme.primaryColor),
                    title: const Text('Export Reports'),
                    subtitle: const Text('Download complaint reports'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      _exportReports();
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

  Widget _buildSettingTile(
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

  void _saveSettings() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Settings saved successfully!'),
        backgroundColor: AppTheme.primaryColor,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showRegionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Default Region'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Chennai District'),
              leading: Radio<String>(
                value: 'Chennai',
                groupValue: 'Chennai',
                onChanged: (value) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Default region updated!'),
                      backgroundColor: AppTheme.primaryColor,
                    ),
                  );
                },
              ),
            ),
            ListTile(
              title: const Text('Coimbatore District'),
              leading: Radio<String>(
                value: 'Coimbatore',
                groupValue: 'Chennai',
                onChanged: (value) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Default region updated!'),
                      backgroundColor: AppTheme.primaryColor,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('English'),
              leading: Radio<String>(
                value: 'English',
                groupValue: 'English',
                onChanged: (value) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Language updated to English!'),
                      backgroundColor: AppTheme.primaryColor,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _showBackupDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Create Backup'),
        content: const Text('This will create a backup of all system data. Continue?'),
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
                  content: Text('Backup created successfully!'),
                  backgroundColor: AppTheme.primaryColor,
                ),
              );
            },
            child: const Text('Create Backup'),
          ),
        ],
      ),
    );
  }

  void _exportReports() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Report export started! You will be notified when complete.'),
        backgroundColor: AppTheme.primaryColor,
        duration: Duration(seconds: 3),
      ),
    );
  }
}