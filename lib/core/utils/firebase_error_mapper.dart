class FirebaseErrorMapper {
  static String map(String code) {
    switch (code) {
      /// LOGIN ERRORS

      case 'user-not-found':
        return "No account found with this email.";

      case 'wrong-password':
        return "Incorrect password.";

      case 'invalid-credential':
        return "Incorrect email or password.";

      case 'invalid-email':
        return "Invalid email format.";

      case 'user-disabled':
        return "This account has been disabled.";

      case 'too-many-requests':
        return "Too many login attempts. Try again later.";

      case 'network-request-failed':
        return "Check your internet connection.";

      case 'user-token-expired':
        return "Session expired. Please login again.";

      case 'operation-not-allowed':
        return "This sign-in method is not enabled.";

      case 'requires-recent-login':
        return "Please login again to continue.";

      /// REGISTER ERRORS

      case 'email-already-in-use':
        return "This email is already registered.";

      case 'weak-password':
        return "Password must be at least 6 characters.";

      case 'credential-already-in-use':
        return "This credential is already associated with another account.";

      case 'account-exists-with-different-credential':
        return "Account exists with different sign-in method.";

      /// DEFAULT

      default:
        return "Something went wrong. Please try again.";
    }
  }
}
