import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../complaints/providers/complaint_provider.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ComplaintProvider>(context, listen: false).fetchUserComplaints();
    });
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
        title: const Text('History'),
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
          tabs: const [
            Tab(text: 'Complaints'),
            Tab(text: 'Feedback'),
            Tab(text: 'Activity'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildComplaintsHistory(),
          _buildFeedbackHistory(),
          _buildActivityHistory(),
        ],
      ),
    );
  }

  Widget _buildComplaintsHistory() {
    return Consumer<ComplaintProvider>(
      builder: (context, complaintProvider, child) {
        if (complaintProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (complaintProvider.complaints.isEmpty) {
          return _buildEmptyState('No complaints history', Icons.assignment_outlined);
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: complaintProvider.complaints.length,
          itemBuilder: (context, index) {
            final complaint = complaintProvider.complaints[index];
            return _buildHistoryCard(
              title: complaintProvider.getCategoryDisplayName(complaint['category']),
              subtitle: complaint['description'],
              status: complaint['status'],
              date: complaint['createdAt'],
              icon: complaintProvider.getCategoryIcon(complaint['category']),
              onTap: () {
                Navigator.pushNamed(context, '/complaint-details', arguments: complaint['id']);
              },
            );
          },
        );
      },
    );
  }

  Widget _buildFeedbackHistory() {
    // Mock feedback data
    final feedbacks = [
      {'title': 'Garbage Collection Feedback', 'rating': 'Satisfied', 'date': '2024-01-15', 'note': 'Quick resolution'},
      {'title': 'Water Supply Feedback', 'rating': 'Not Satisfied', 'date': '2024-01-10', 'note': 'Took too long'},
    ];

    if (feedbacks.isEmpty) {
      return _buildEmptyState('No feedback history', Icons.feedback_outlined);
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: feedbacks.length,
      itemBuilder: (context, index) {
        final feedback = feedbacks[index];
        return _buildHistoryCard(
          title: feedback['title']!,
          subtitle: feedback['note']!,
          status: feedback['rating']!,
          date: feedback['date']!,
          icon: Icons.feedback,
          onTap: () {},
        );
      },
    );
  }

  Widget _buildActivityHistory() {
    // Mock activity data
    final activities = [
      {'title': 'Profile Updated', 'description': 'Updated address information', 'date': '2024-01-20'},
      {'title': 'Complaint Submitted', 'description': 'Garbage collection issue reported', 'date': '2024-01-18'},
      {'title': 'OTP Verified', 'description': 'Phone number verification completed', 'date': '2024-01-15'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: activities.length,
      itemBuilder: (context, index) {
        final activity = activities[index];
        return _buildHistoryCard(
          title: activity['title']!,
          subtitle: activity['description']!,
          status: 'Completed',
          date: activity['date']!,
          icon: Icons.history,
          onTap: () {},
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
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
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
      ),
    );
  }

  Widget _buildEmptyState(String message, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            message,
            style: AppTheme.headlineSmall.copyWith(color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }
}