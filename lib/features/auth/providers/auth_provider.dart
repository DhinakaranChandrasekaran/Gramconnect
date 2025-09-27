import 'package:flutter/material.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/services/storage_service.dart';
import '../../../core/utils/error_handler.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService;

  AuthProvider(this._authService);

  bool _isLoading = false;
  bool _isAuthenticated = false;
  String? _userId;
  String? _userRole;
  bool _profileCompleted = false;
  String? _error;
  String? _userName;
  String? _adminName;
  String? _assignedDistrict;

  // OTP verification state
  bool _showOtpVerification = false;
  String _otpIdentifier = '';
  String _otpType = '';
  int _otpResendCooldown = 0;
  String? _developmentOtp;

  // Getters
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;
  String? get userId => _userId;
  String? get userRole => _userRole;
  bool get profileCompleted => _profileCompleted;
  String? get error => _error;
  String? get userName => _userName;
  String? get adminName => _adminName;
  String? get assignedDistrict => _assignedDistrict;
  bool get showOtpVerification => _showOtpVerification;
  String get otpIdentifier => _otpIdentifier;
  String get otpType => _otpType;
  int get otpResendCooldown => _otpResendCooldown;
  String? get developmentOtp => _developmentOtp;

  // Check authentication status
  Future<void> checkAuthStatus() async {
    _setLoading(true);

    try {
      final isAuth = await _authService.isAuthenticated();
      if (isAuth) {
        final userInfo = await _authService.getCurrentUserInfo();
        _userId = userInfo['userId'];
        _userRole = userInfo['role'];
        _profileCompleted = userInfo['profileCompleted'] ?? false;
        _isAuthenticated = true;
      } else {
        _isAuthenticated = false;
      }
    } catch (e) {
      _setError('Failed to check authentication status');
    } finally {
      _setLoading(false);
    }
  }

  // Sign up - OTP sent to phone number only
  Future<bool> signup({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final result = await _authService.signup(
        fullName: fullName,
        email: email,
        phoneNumber: phoneNumber,
        password: password,
      );

      if (result.isSuccess) {
        // For signup, always send OTP to phone number
        _prepareOtpVerification(
          identifier: phoneNumber,
          type: 'PHONE_REGISTRATION',
        );

        // Store development OTP if available
        _developmentOtp = result.otp;
        return true;
      } else {
        _setError(ErrorHandler.getDisplayMessage(result.error ?? 'Signup failed'));
        return false;
      }
    } catch (e) {
      _setError(ErrorHandler.getDisplayMessage(e.toString()));
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Login - OTP sent to email or phone based on input
  Future<bool> login({
    required String identifier,
    String? password,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final result = await _authService.login(
        identifier: identifier,
        password: password,
      );

      if (result.isSuccess) {
        // Login generates OTP, so prepare for OTP verification
        _prepareOtpVerification(
          identifier: identifier,
          type: _isEmail(identifier) ? 'EMAIL_LOGIN' : 'PHONE_LOGIN',
        );

        // Store development OTP if available
        _developmentOtp = result.otp;
        return true;
      } else {
        _setError(ErrorHandler.getDisplayMessage(result.error ?? 'Login failed'));
        return false;
      }
    } catch (e) {
      _setError(ErrorHandler.getDisplayMessage(e.toString()));
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Admin Login (separate method for password-based admin login)
  Future<bool> adminLogin({
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      // First verify admin credentials with password
      final result = await _authService.adminLogin(
        email: email,
        password: password,
      );

      if (result.isSuccess) {
        // Generate OTP after password verification
        final otpResult = await _authService.generateOtp(
          identifier: email,
          type: 'ADMIN_LOGIN',
        );

        if (otpResult.isSuccess) {
          _prepareOtpVerification(
            identifier: email,
            type: 'ADMIN_LOGIN',
          );

          // Store development OTP
          _developmentOtp = otpResult.otp;
          return true;
        } else {
          _setError(ErrorHandler.getDisplayMessage(otpResult.error ?? 'Failed to generate OTP'));
          return false;
        }
      } else {
        _setError(ErrorHandler.getDisplayMessage(result.error ?? 'Admin login failed'));
        return false;
      }
    } catch (e) {
      _setError(ErrorHandler.getDisplayMessage(e.toString()));
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Direct admin login (for password verification)
  Future<bool> directAdminLogin({
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final result = await _authService.adminLogin(
        email: email,
        password: password,
      );

      if (result.isSuccess) {
        _userId = result.userId;
        _userRole = result.role;
        _profileCompleted = result.profileCompleted ?? true;
        _isAuthenticated = true;
        return true;
      } else {
        _setError(ErrorHandler.getDisplayMessage(result.error ?? 'Admin login failed'));
        return false;
      }
    } catch (e) {
      _setError(ErrorHandler.getDisplayMessage(e.toString()));
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Generate OTP
  Future<bool> generateOtp({
    required String identifier,
    required String type,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final result = await _authService.generateOtp(
        identifier: identifier,
        type: type,
      );

      if (result.isSuccess) {
        _prepareOtpVerification(
          identifier: identifier,
          type: type,
        );

        // Store development OTP
        _developmentOtp = result.otp;
        return true;
      } else {
        _setError(ErrorHandler.getOtpErrorMessage(result.error ?? 'Failed to generate OTP'));
        return false;
      }
    } catch (e) {
      _setError(ErrorHandler.getDisplayMessage(e.toString()));
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Verify OTP
  Future<bool> verifyOtp({
    String? identifier,
    String? type,
    required String otp,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      print('🔐 Frontend: Verifying OTP for ${identifier ?? _otpIdentifier} type ${type ?? _otpType}');

      final result = await _authService.verifyOtp(
        identifier: identifier ?? _otpIdentifier,
        type: type ?? _otpType,
        otp: otp,
      );

      if (result.isSuccess) {
        print('✅ Frontend: OTP verification successful');
        _userId = result.userId;
        _userRole = result.role;
        _profileCompleted = result.profileCompleted ?? false;
        _userName = result.userName;
        _adminName = result.adminName;
        _assignedDistrict = result.assignedDistrict;
        _isAuthenticated = true;
        _showOtpVerification = false;
        _developmentOtp = null; // Clear development OTP

        // Set Aadhaar verified if this was Aadhaar OTP
        if (type == 'AADHAAR') {
          // This would be handled by profile providers
        }

        return true;
      } else {
        print('❌ Frontend: OTP verification failed - ${result.error}');
        _setError(ErrorHandler.getOtpErrorMessage(result.error ?? 'OTP verification failed'));
        return false;
      }
    } catch (e) {
      print('❌ Frontend: OTP verification exception - $e');
      _setError(ErrorHandler.getDisplayMessage(e.toString()));
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Resend OTP
  Future<bool> resendOtp() async {
    _setLoading(true);
    _clearError();

    try {
      final result = await _authService.resendOtp(
        identifier: _otpIdentifier,
        type: _otpType,
      );

      if (result.isSuccess) {
        _startResendCooldown();

        // Store development OTP
        _developmentOtp = result.otp;
        return true;
      } else {
        _setError(result.error ?? 'Failed to resend OTP');
        return false;
      }
    } catch (e) {
      _setError('An unexpected error occurred');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Google Sign In
  Future<bool> googleSignIn(String idToken) async {
    _setLoading(true);
    _clearError();

    try {
      final result = await _authService.googleSignIn(idToken);

      if (result.isSuccess) {
        _userId = result.userId;
        _userRole = result.role;
        _profileCompleted = result.profileCompleted ?? false;
        _isAuthenticated = true;
        return true;
      } else {
        _setError(result.error ?? 'Google Sign-In failed');
        return false;
      }
    } catch (e) {
      _setError('An unexpected error occurred');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Logout
  Future<void> logout() async {
    await _authService.logout();
    _userId = null;
    _userRole = null;
    _profileCompleted = false;
    _isAuthenticated = false;
    _showOtpVerification = false;
    notifyListeners();
  }

  // Prepare OTP verification
  void _prepareOtpVerification({
    required String identifier,
    required String type,
  }) {
    _otpIdentifier = identifier;
    _otpType = type;
    _showOtpVerification = true;
    notifyListeners();
  }

  // Start resend cooldown
  void _startResendCooldown() {
    _otpResendCooldown = 60;
    notifyListeners();

    _countdown();
  }

  void _countdown() {
    Future.delayed(const Duration(seconds: 1), () {
      if (_otpResendCooldown > 0) {
        _otpResendCooldown--;
        notifyListeners();
        _countdown();
      }
    });
  }

  // Helper methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _clearError();
  }

  void setError(String error) {
    _setError(error);
  }

  void backToAuth() {
    _showOtpVerification = false;
    notifyListeners();
  }

  bool _isEmail(String input) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(input);
  }

  // Save authentication data to storage
  Future<void> _saveAuthData(Map<String, dynamic> data) async {
    if (data['token'] != null) {
      await StorageService.saveToken(data['token']);
    }
    if (data['userId'] != null) {
      await StorageService.saveUserId(data['userId']);
    }
    if (data['role'] != null) {
      await StorageService.saveUserRole(data['role']);
    }
    if (data['profileCompleted'] != null) {
      await StorageService.saveProfileCompleted(data['profileCompleted']);
    }
    if (data['userName'] != null) {
      await StorageService.saveString('user_name', data['userName']);
    }
    if (data['adminName'] != null) {
      await StorageService.saveString('admin_name', data['adminName']);
    }
    if (data['assignedDistrict'] != null) {
      await StorageService.saveString('assigned_district', data['assignedDistrict']);
    }
  }
}