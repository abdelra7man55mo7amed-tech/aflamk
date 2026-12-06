
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:aflamk/core/widgets/AuthMessage.dart';

class FirebaseAuthErrorHandler {
  static void handle(
    BuildContext context,
    FirebaseAuthException e,
  ) {
    String message;
    SnackBarType type = SnackBarType.error;

    switch (e.code) {
      case 'invalid-email':
        message = 'Please enter a valid email address.';
        type = SnackBarType.warning;
        break;

      case 'user-disabled':
        message = 'Your account has been disabled.';
        break;

      case 'user-not-found':
        message = 'No account found with this email.';
        break;

      case 'wrong-password':
      case 'invalid-credential':
        message = 'Invalid email or password.';
        break;

      case 'email-already-in-use':
        message = 'This email is already registered.';
        break;

      case 'weak-password':
        message = 'Your password is too weak.';
        type = SnackBarType.warning;
        break;

      case 'too-many-requests':
        message = 'Too many attempts. Please try again later.';
        type = SnackBarType.warning;
        break;

      case 'network-request-failed':
        message = 'Check your internet connection.';
        type = SnackBarType.warning;
        break;

      case 'operation-not-allowed':
        message = 'This authentication method is not enabled.';
        break;

      default:
        message = 'Something went wrong. Please try again.';
    }

    CustomSnackBar.show(
      context,
      message: message,
      type: type,
    );
  }
}
