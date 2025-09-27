class ErrorHandler {
  static String getDisplayMessage(String? error) {
    if (error == null) return 'An unexpected error occurred';

    // Convert backend errors to user-friendly messages
    final errorLower = error.toLowerCase();

    if (errorLower.contains('network') || errorLower.contains('connection')) {
      return 'Please check your internet connection and try again';
    }

    if (errorLower.contains('timeout')) {
      return 'Request timed out. Please try again';
    }

    if (errorLower.contains('unauthorized') || errorLower.contains('401')) {
      return 'Session expired. Please login again';
    }

    if (errorLower.contains('forbidden') || errorLower.contains('403')) {
      return 'You don\'t have permission to perform this action';
    }

    if (errorLower.contains('not found') || errorLower.contains('404')) {
      return 'The requested information was not found';
    }

    if (errorLower.contains('conflict') || errorLower.contains('409')) {
      return 'This information already exists';
    }

    if (errorLower.contains('too many requests') || errorLower.contains('429')) {
      return 'Too many attempts. Please wait and try again';
    }

    if (errorLower.contains('server') || errorLower.contains('500')) {
      return 'Server is temporarily unavailable. Please try again later';
    }

    if (errorLower.contains('email already exists')) {
      return 'An account with this email already exists';
    }

    if (errorLower.contains('phone already exists')) {
      return 'An account with this phone number already exists';
    }

    if (errorLower.contains('invalid otp') || errorLower.contains('otp')) {
      return 'Invalid or expired OTP. Please try again';
    }

    if (errorLower.contains('password')) {
      return 'Invalid password. Please check and try again';
    }

    if (errorLower.contains('user not found')) {
      return 'Account not found. Please check your details or sign up';
    }

    if (errorLower.contains('invalid credentials')) {
      return 'Invalid email or password. Please try again';
    }

    // For any other backend errors, return a generic message
    if (error.contains('Exception') || error.contains('Error') || error.contains('http')) {
      return 'Something went wrong. Please try again';
    }

    // If it's already a user-friendly message, return as is
    return error;
  }

  static String getOtpErrorMessage(String? error) {
    if (error == null) return 'OTP verification failed';

    final errorLower = error.toLowerCase();

    if (errorLower.contains('expired')) {
      return 'OTP has expired. Please request a new one';
    }

    if (errorLower.contains('invalid')) {
      return 'Invalid OTP. Please check and try again';
    }

    if (errorLower.contains('attempts') || errorLower.contains('blocked')) {
      return 'Too many failed attempts. Please wait 15 minutes';
    }

    if (errorLower.contains('resend limit')) {
      return 'Resend limit reached. Please try again later';
    }

    return 'OTP verification failed. Please try again';
  }

  static String getLocationErrorMessage(String? error) {
    if (error == null) return 'Location access failed';

    final errorLower = error.toLowerCase();

    if (errorLower.contains('permission')) {
      return 'Location permission denied. Please enable in settings';
    }

    if (errorLower.contains('disabled') || errorLower.contains('service')) {
      return 'Location services are disabled. Please enable GPS';
    }

    if (errorLower.contains('timeout')) {
      return 'Location request timed out. Please try again';
    }

    return 'Unable to get your location. Please try again';
  }
}