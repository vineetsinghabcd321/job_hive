class AuthValidator {
  static String? validateLogin(String email, String password) {
    if (email.trim().isEmpty) {
      return 'Please enter email';
    }

    if (!_isValidEmail(email.trim())) {
      return 'Please enter a valid email';
    }

    if (password.isEmpty) {
      return 'Please enter password';
    }

    if (password.length <= 6) {
      return 'Password must be at least 7 characters';
    }

    return null;
  }

  static String? validateSignUp({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
    required bool acceptedTerms,
  }) {
    if (name.trim().isEmpty) {
      return 'Please enter name';
    }

    if (email.trim().isEmpty) {
      return 'Please enter email';
    }

    if (!_isValidEmail(email.trim())) {
      return 'Please enter a valid email';
    }

    if (password.isEmpty) {
      return 'Please enter password';
    }

    if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }

    if (confirmPassword.isEmpty) {
      return 'Please confirm your password';
    }

    if (password != confirmPassword) {
      return 'Passwords do not match';
    }

    if (!acceptedTerms) {
      return 'Please accept the terms and conditions';
    }

    return null;
  }

  static bool _isValidEmail(String email) {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
  }
}
