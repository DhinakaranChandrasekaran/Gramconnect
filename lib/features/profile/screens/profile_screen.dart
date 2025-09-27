import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/services/storage_service.dart';
import '../../auth/providers/auth_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _currentLanguage = 'English';
  bool _isTamil = false;
  String? _userName;
  String? _adminName;
  String? _assignedDistrict;

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
  }

  void _loadUserInfo() async {
    _userName = await StorageService.getString('user_name');
    _adminName = await StorageService.getString('admin_name');
    _assignedDistrict = await StorageService.getString('assigned_district');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Profile Header (Full Width with left avatar, right name/role)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // Left: Avatar (modest width)
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.white.withOpacity(0.2),
                        child: Icon(
                          authProvider.userRole == 'ADMIN' || authProvider.userRole == 'SUPER_ADMIN'
                              ? Icons.admin_panel_settings
                              : Icons.person,
                          size: 30,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(width: 16),

                      // Right: Name and role (occupying remaining width)
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _getUserDisplayName(authProvider),
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                fontFamily: 'Inter',
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _getUserRoleDisplay(authProvider),
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white70,
                                fontFamily: 'Inter',
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Profile Options
                _buildProfileOption(
                  icon: Icons.person_outline,
                  title: _currentLanguage == 'Tamil' ? 'சுயவிவரத்தைத் திருத்து' : 'Edit Profile',
                  subtitle: _currentLanguage == 'Tamil' ? 'உங்கள் தனிப்பட்ட தகவலைப் புதுப்பிக்கவும்' : 'Update your personal information',
                  onTap: () {
                    Navigator.pushNamed(context, '/edit-profile');
                  },
                ),

                _buildProfileOption(
                  icon: Icons.lock_outline,
                  title: _currentLanguage == 'Tamil' ? 'கடவுச்சொல்லை மாற்று' : 'Change Password',
                  subtitle: _currentLanguage == 'Tamil' ? 'உங்கள் கணக்கு கடவுச்சொல்லைப் புதுப்பிக்கவும்' : 'Update your account password',
                  onTap: () {
                    Navigator.pushNamed(context, '/change-password');
                  },
                ),

                _buildProfileOption(
                  icon: Icons.notifications_outlined,
                  title: _currentLanguage == 'Tamil' ? 'அறிவிப்புகள்' : 'Notifications',
                  subtitle: _currentLanguage == 'Tamil' ? 'அறிவிப்பு விருப்பங்களை நிர்வகிக்கவும்' : 'Manage notification preferences',
                  onTap: () {
                    Navigator.pushNamed(context, '/notification-settings');
                  },
                ),

                _buildProfileOption(
                  icon: Icons.language_outlined,
                  title: _isTamil ? 'மொழி' : 'Language',
                  subtitle: '$_currentLanguage / ${_isTamil ? 'English' : 'தமிழ்'}',
                  onTap: () {
                    _showLanguageDialog(context);
                  },
                ),

                _buildProfileOption(
                  icon: Icons.help_outline,
                  title: _isTamil ? 'உதவி மற்றும் ஆதரவு' : 'Help & Support',
                  subtitle: _isTamil ? 'உதவி பெறுங்கள் மற்றும் ஆதரவைத் தொடர்பு கொள்ளுங்கள்' : 'Get help and contact support',
                  onTap: () {
                    Navigator.pushNamed(context, '/help');
                  },
                ),

                _buildProfileOption(
                  icon: Icons.info_outline,
                  title: _isTamil ? 'பற்றி' : 'About',
                  subtitle: _isTamil ? 'பயன்பாட்டு பதிப்பு மற்றும் தகவல்' : 'App version and information',
                  onTap: () {
                    Navigator.pushNamed(context, '/about');
                  },
                ),

                _buildProfileOption(
                  icon: Icons.rate_review_outlined,
                  title: _isTamil ? 'மதிப்பாய்வு' : 'Review App',
                  subtitle: _isTamil ? 'பயன்பாட்டைப் பற்றி உங்கள் கருத்தைப் பகிரவும்' : 'Share your feedback about the app',
                  onTap: () {
                    Navigator.pushNamed(context, '/review');
                  },
                ),

                const SizedBox(height: 16),

                // Logout Button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _showLogoutDialog(context, authProvider),
                    icon: const Icon(Icons.logout, color: AppTheme.errorColor),
                    label: Text(
                      _isTamil ? 'வெளியேறு' : 'Logout',
                      style: const TextStyle(color: AppTheme.errorColor),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppTheme.errorColor),
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          );
        },
      ),
    );
  }

  String _getUserDisplayName(AuthProvider authProvider) {
    if (authProvider.userRole == 'SUPER_ADMIN') {
      return 'Super Admin — ${_adminName ?? 'Administrator'}';
    } else if (authProvider.userRole == 'ADMIN') {
      return 'District Admin — ${_assignedDistrict ?? 'Chennai'}';
    } else {
      return _userName ?? 'User';
    }
  }

  String _getUserRoleDisplay(AuthProvider authProvider) {
    if (authProvider.userRole == 'SUPER_ADMIN') {
      return 'System Administrator';
    } else if (authProvider.userRole == 'ADMIN') {
      return '${_assignedDistrict ?? 'Chennai'} District';
    } else {
      return 'Village Resident';
    }
  }

  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primaryColor),
        title: Text(title, style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppTheme.textPrimary,
          fontFamily: 'Inter',
        )),
        subtitle: Text(subtitle, style: const TextStyle(
          fontSize: 14,
          color: AppTheme.textSecondary,
          fontFamily: 'Inter',
        )),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(_isTamil ? 'மொழியைத் தேர்ந்தெடுக்கவும்' : 'Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('English'),
              leading: Radio<String>(
                value: 'English',
                groupValue: _currentLanguage,
                onChanged: (value) {
                  setState(() {
                    _currentLanguage = 'English';
                    _isTamil = false;
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Language changed to English'),
                      backgroundColor: AppTheme.primaryColor,
                      duration: Duration(seconds: 3),
                    ),
                  );
                },
              ),
            ),
            ListTile(
              title: const Text('தமிழ் (Tamil)'),
              leading: Radio<String>(
                value: 'Tamil',
                groupValue: _currentLanguage,
                onChanged: (value) {
                  setState(() {
                    _currentLanguage = 'Tamil';
                    _isTamil = true;
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('மொழி தமிழுக்கு மாற்றப்பட்டது'),
                      backgroundColor: AppTheme.primaryColor,
                      duration: Duration(seconds: 3),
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
            child: Text(_isTamil ? 'ரத்து செய்' : 'Cancel'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(_isTamil ? 'வெளியேறு' : 'Logout'),
        content: Text(_isTamil ? 'நீங்கள் நிச்சயமாக வெளியேற விரும்புகிறீர்களா?' : 'Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(_isTamil ? 'ரத்து செய்' : 'Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              await authProvider.logout();
              if (context.mounted) {
                Navigator.of(context).pushNamedAndRemoveUntil(
                  '/',
                      (route) => false,
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
            ),
            child: Text(_isTamil ? 'வெளியேறு' : 'Logout'),
          ),
        ],
      ),
    );
  }
}