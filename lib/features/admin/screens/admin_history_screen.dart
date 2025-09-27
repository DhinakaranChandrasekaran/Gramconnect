import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class AdminHistoryScreen extends StatefulWidget {
  const AdminHistoryScreen({super.key});

  @override
  State<AdminHistoryScreen> createState() => _AdminHistoryScreenState();
}

class _AdminHistoryScreenState extends State<AdminHistoryScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Admin History'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontFamily: 'Inter',
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w500,
            fontFamily: 'Inter',
          ),
          isScrollable: true,
          tabs: const [
            Tab(text: 'Actions'),
            Tab(text: 'Complaints'),
            Tab(text: 'Users'),
            Tab(text: 'System'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildAdminActions(),
          _buildComplaintActions(),
          _buildUserActions(),
          _buildSystemActions(),
        ],
      ),
    );
  }

  Widget _buildAdminActions() {
    final actions = [
      {'title': 'Complaint Status Updated', 'description': 'Changed complaint #123 to Resolved', 'date': '2024-01-20', 'type': 'Update'},
      {'title': 'User Account Activated', 'description': 'Activated user john@example.com', 'date': '2024-01-19', 'type': 'User'},
      {'title': 'Schedule Created', 'description': 'Created garbage schedule for Ward 1', 'date': '2024-01-18', 'type': 'Schedule'},
      {'title': 'Notification Sent', 'description': 'Sent system notification to all users', 'date': '2024-01-17', 'type': 'Notification'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: actions.length,
      itemBuilder: (context, index) {
        final action = actions[index];
        return _buildHistoryCard(
          title: action['title']!,
          subtitle: action['description']!,
          status: action['type']!,
          date: action['date']!,
          icon: _getActionIcon(action['type']!),
        );
      },
    );
  }

  Widget _buildComplaintActions() {
    final complaints = [
      {'title': 'Garbage Collection Issue', 'action': 'Status Updated to Resolved', 'date': '2024-01-20'},
      {'title': 'Water Supply Problem', 'action': 'Status Updated to In Progress', 'date': '2024-01-19'},
      {'title': 'Road Damage Report', 'action': 'Status Updated to Pending', 'date': '2024-01-18'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: complaints.length,
      itemBuilder: (context, index) {
        final complaint = complaints[index];
        return _buildHistoryCard(
          title: complaint['title']!,
          subtitle: complaint['action']!,
          status: 'Updated',
          date: complaint['date']!,
          icon: Icons.assignment,
        );
      },
    );
  }

  Widget _buildUserActions() {
    final users = [
      {'title': 'New User Registration', 'description': 'john.doe@example.com registered', 'date': '2024-01-20'},
      {'title': 'Profile Completion', 'description': 'jane.smith@example.com completed profile', 'date': '2024-01-19'},
      {'title': 'Account Verification', 'description': 'bob.johnson@example.com verified Aadhaar', 'date': '2024-01-18'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: users.length,
      itemBuilder: (context, index) {
        final user = users[index];
        return _buildHistoryCard(
          title: user['title']!,
          subtitle: user['description']!,
          status: 'Completed',
          date: user['date']!,
          icon: Icons.person,
        );
      },
    );
  }

  Widget _buildSystemActions() {
    final system = [
      {'title': 'Database Backup', 'description': 'Automated backup completed successfully', 'date': '2024-01-20'},
      {'title': 'System Update', 'description': 'Application updated to version 1.0.1', 'date': '2024-01-15'},
      {'title': 'Security Scan', 'description': 'Weekly security scan completed', 'date': '2024-01-10'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: system.length,
      itemBuilder: (context, index) {
        final item = system[index];
        return _buildHistoryCard(
          title: item['title']!,
          subtitle: item['description']!,
          status: 'System',
          date: item['date']!,
          icon: Icons.settings,
        );
      },
    );
  }

  Widget _buildHistoryCard({
    required String title,
    required String subtitle,
    required String status,
    required String date,
    required IconData icon,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: AppTheme.primaryColor, size: 20),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTheme.titleSmall),
                  const SizedBox(height: 4),
                  Text(subtitle, style: AppTheme.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text(date, style: AppTheme.bodySmall.copyWith(color: AppTheme.textTertiary)),
                ],
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                status,
                style: const TextStyle(
                  color: AppTheme.primaryColor,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getActionIcon(String type) {
    switch (type.toLowerCase()) {
      case 'update':
        return Icons.update;
      case 'user':
        return Icons.person;
      case 'schedule':
        return Icons.schedule;
      case 'notification':
        return Icons.notifications;
      default:
        return Icons.history;
    }
  }
}