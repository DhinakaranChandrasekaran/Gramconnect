import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Help & Support'),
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
                      Icons.help_outline,
                      size: 48,
                      color: AppTheme.primaryColor,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'How can we help you?',
                      style: AppTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Find answers to common questions or contact support',
                      style: AppTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // FAQ Section
            const Text(
              'Frequently Asked Questions',
              style: AppTheme.titleLarge,
            ),

            const SizedBox(height: 12),

            ..._buildFAQList(),

            const SizedBox(height: 24),

            // Contact Support
            const Text(
              'Contact Support',
              style: AppTheme.titleLarge,
            ),

            const SizedBox(height: 12),

            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.email_outlined, color: AppTheme.primaryColor),
                    title: const Text('Email Support'),
                    subtitle: const Text('support@gramconnect.com'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Opening email app...'),
                          backgroundColor: AppTheme.primaryColor,
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.phone_outlined, color: AppTheme.primaryColor),
                    title: const Text('Phone Support'),
                    subtitle: const Text('+91 9876543210'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Opening phone app...'),
                          backgroundColor: AppTheme.primaryColor,
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.chat_outlined, color: AppTheme.primaryColor),
                    title: const Text('Live Chat'),
                    subtitle: const Text('Chat with our support team'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Live chat coming soon!'),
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

  List<Widget> _buildFAQList() {
    final faqs = [
      {
        'question': 'How do I report a civic issue?',
        'answer': 'Go to Home → New Complaint → Select category → Fill details → Submit with live location.',
      },
      {
        'question': 'How long does it take to resolve complaints?',
        'answer': 'Most complaints are resolved within 24-48 hours. You can send reminders after 24 hours.',
      },
      {
        'question': 'How do I check garbage collection schedule?',
        'answer': 'Go to Garbage tab to view your area\'s collection schedule and report missed pickups.',
      },
      {
        'question': 'Can I use the app offline?',
        'answer': 'Yes, you can create complaint drafts offline. They will sync when you\'re back online.',
      },
      {
        'question': 'How do I verify my Aadhaar?',
        'answer': 'During profile completion, enter your 12-digit Aadhaar number and verify with OTP.',
      },
    ];

    return faqs.map((faq) {
      return Card(
        margin: const EdgeInsets.only(bottom: 8),
        child: ExpansionTile(
          title: Text(faq['question']!, style: AppTheme.titleSmall),
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(faq['answer']!, style: AppTheme.bodyMedium),
            ),
          ],
        ),
      );
    }).toList();
  }
}