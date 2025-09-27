import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/otp_verification_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          // Show OTP verification screen if needed
          if (authProvider.showOtpVerification) {
            return OtpVerificationScreen(
              identifier: authProvider.otpIdentifier,
              type: authProvider.otpType,
            );
          }

          return Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.white, // Light background
            child: SafeArea(
              child: Column(
                children: [
                  // Header
                  _buildHeader(),

                  // Auth Form Container
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(top: 20),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                      ),
                      child: _isLogin ? const LoginScreen() : const SignupScreen(),
                    ),
                  ),

                  // Admin Bar at Bottom (only on login page)
                  if (_isLogin) _buildAdminBar(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        children: [
          // Logo
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(
              Icons.location_city,
              size: 40,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 20),

          // Welcome Text
          Text(
            _isLogin ? 'Welcome Back' : 'Create Account',
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
              fontFamily: 'Inter',
            ),
          ),

          const SizedBox(height: 8),

          // Subtitle
          Text(
            _isLogin
                ? 'Sign in to your account'
                : 'Create your new account',
            style: const TextStyle(
              fontSize: 16,
              color: AppTheme.textSecondary,
              fontFamily: 'Inter',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdminBar() {
    return Container(
      width: double.infinity,
      height: 60,
      color: AppTheme.primaryColor,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.pushNamed(context, '/admin-login');
          },
          child: const Center(
            child: Text(
              'ADMIN',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 2,
                fontFamily: 'Inter',
              ),
            ),
          ),
        ),
      ),
    );
  }
}