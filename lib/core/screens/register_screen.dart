import 'package:aflamk/core/screens/login_screen.dart';
import 'package:aflamk/core/screens/home_screen.dart';
import 'package:aflamk/core/services/google_services.dart';
import 'package:aflamk/core/widgets/PrimaryButton.dart';
import 'package:aflamk/core/widgets/authCard.dart';
import 'package:aflamk/core/widgets/authCheckbox.dart';
import 'package:aflamk/core/widgets/authFiled.dart';
import 'package:aflamk/core/widgets/authFooter.dart';
import 'package:aflamk/core/widgets/authHeader.dart';
import 'package:aflamk/core/widgets/authLabel.dart';
import 'package:aflamk/core/widgets/authScaffold.dart';
import 'package:aflamk/core/widgets/AuthMessage.dart';
import 'package:aflamk/core/widgets/error_handel.dart';
import 'package:aflamk/core/widgets/loading.dart';
import 'package:aflamk/core/widgets/orAuth.dart';
import 'package:aflamk/core/widgets/passwordVisably.dart';
import 'package:aflamk/core/widgets/socila_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  static const _fieldColor = Color(0xFF19191D);
  static const _hintColor = Color(0xFF777680);
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleAuthService _googleAuthService = GoogleAuthService();
  bool passwordVisible = false;
  bool confirmPasswordVisible = false;
  bool agreeToTerms = false;
  bool isLoading = false;
  bool isLoadingDialogVisible = false;
  Future<void> _showLoading(String message) async {
    await LoadingDialog.show(context: context, message: message);
    isLoadingDialogVisible = true;
  }

  void _hideLoading() {
    if (isLoadingDialogVisible && mounted) {
      LoadingDialog.hide(context);
      isLoadingDialogVisible = false;
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      children: [
        const AuthHeader(
          title: 'Create Your Account',
          subtitle: 'Join CineScope and start exploring your favorite\nmovies.',
          image: "assets/imgs/logo.png",
        ),
        const SizedBox(height: 17),
        _buildRegisterCard(),
        const SizedBox(height: 18),
        AuthFooterLink(
          text: 'Already have an account? ',
          actionText: 'Login',
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          },
        ),
      ],
    );
  }

  Widget _buildRegisterCard() {
    return AuthCard(
      padding: const EdgeInsets.fromLTRB(11, 13, 11, 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AuthLabel('Full Name'),
          const SizedBox(height: 6),
          AuthInputField(
            controller: nameController,
            hint: 'Alex Turner',
            icon: Icons.person_outline_rounded,
            backgroundColor: _fieldColor,
            hintColor: _hintColor,
          ),
          const SizedBox(height: 12),
          const AuthLabel('Email Address'),
          const SizedBox(height: 6),
          AuthInputField(
            controller: emailController,
            hint: 'alex.turner@cinema.com',
            icon: Icons.mail_outline_rounded,
            keyboardType: TextInputType.emailAddress,
            backgroundColor: _fieldColor,
            hintColor: _hintColor,
          ),
          const SizedBox(height: 12),
          const AuthLabel('Password'),
          const SizedBox(height: 6),
          AuthInputField(
            controller: passwordController,
            hint: '••••••••',
            icon: Icons.lock_outline_rounded,
            obscureText: !passwordVisible,
            backgroundColor: _fieldColor,
            hintColor: _hintColor,
            suffixIcon: PasswordVisibilityButton(
              visible: passwordVisible,
              onTap: () {
                setState(() {
                  passwordVisible = !passwordVisible;
                });
              },
            ),
          ),
          const SizedBox(height: 12),
          const AuthLabel('Confirm Password'),
          const SizedBox(height: 6),
          AuthInputField(
            controller: confirmPasswordController,
            hint: '••••••••',
            icon: Icons.lock_outline_rounded,
            obscureText: !confirmPasswordVisible,
            backgroundColor: _fieldColor,
            hintColor: _hintColor,
            suffixIcon: PasswordVisibilityButton(
              visible: confirmPasswordVisible,
              onTap: () {
                setState(() {
                  confirmPasswordVisible = !confirmPasswordVisible;
                });
              },
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              setState(() {
                agreeToTerms = !agreeToTerms;
              });
            },
            child: Row(
              children: [
                AuthCheckbox(
                  value: agreeToTerms,
                  uncheckedColor: const Color(0xFF303034),
                  uncheckedBorderColor: Colors.white.withOpacity(0.04),
                  duration: const Duration(milliseconds: 180),
                ),
                const SizedBox(width: 8),
                const Text(
                  'I agree to the ',
                  style: TextStyle(color: Color(0xFF929198), fontSize: 9),
                ),
                GestureDetector(
                  onTap: () {
                    // Open Terms & Conditions
                  },
                  child: const Text(
                    'Terms & Conditions',
                    style: TextStyle(
                      color: Color(0xFF929198),
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 17),
          PrimaryButton(
            onPressed: _onCreateAccount,
            child: const Text(
              'Create Account',
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 13),
          const OrDivider(),
          const SizedBox(height: 11),
          SocialButton(
            title: 'Continue with Google',
            height: 32,
            borderRadius: 30,
            icon: FaIcon(FontAwesomeIcons.google),
            onTap: _onGoogleSignIn,
          ),
        ],
      ),
    );
  }

  Future<void> _onCreateAccount() async {
    if (isLoading) return;

    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;

    if (name.isEmpty) {
      CustomSnackBar.show(
        context,
        message: 'Please enter your full name.',
        type: SnackBarType.warning,
      );
      return;
    }

    if (email.isEmpty) {
      CustomSnackBar.show(
        context,
        message: 'Please enter your email address.',
        type: SnackBarType.warning,
      );
      return;
    }

    final emailRegex = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');

    if (!emailRegex.hasMatch(email)) {
      CustomSnackBar.show(
        context,
        message: 'Please enter a valid email address.',
        type: SnackBarType.warning,
      );
      return;
    }

    if (password.isEmpty) {
      CustomSnackBar.show(
        context,
        message: 'Please enter your password.',
        type: SnackBarType.warning,
      );
      return;
    }

    if (confirmPassword.isEmpty) {
      CustomSnackBar.show(
        context,
        message: 'Please confirm your password.',
        type: SnackBarType.warning,
      );
      return;
    }

    if (password != confirmPassword) {
      CustomSnackBar.show(
        context,
        message: 'Passwords do not match.',
        type: SnackBarType.warning,
      );
      return;
    }

    if (!agreeToTerms) {
      CustomSnackBar.show(
        context,
        message: 'Please agree to Terms & Conditions.',
        type: SnackBarType.warning,
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      await _showLoading('Creating your account...');

      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;

      if (user != null) {
        await user.updateDisplayName(name);

        if (!mounted) return;

        _hideLoading();

        CustomSnackBar.show(
          context,
          message: 'Account created successfully!',
          type: SnackBarType.success,
        );

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
          (route) => false,
        );
      }
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      _hideLoading();
      FirebaseAuthErrorHandler.handle(context, e);
    } catch (e) {
      if (!mounted) return;
      _hideLoading();
      CustomSnackBar.show(
        context,
        message: 'Something went wrong. Please try again.',
        type: SnackBarType.error,
      );
    } finally {
      _hideLoading();
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }
  Future<void> _onGoogleSignIn() async {
    if (isLoading) return;
    setState(() {
      isLoading = true;
    });
    try {
      await _showLoading('Connecting to Google...');
      final credential = await _googleAuthService.signInWithGoogle();
      if (!mounted) return;
      if (credential == null || credential.user == null) {
        _hideLoading();
        CustomSnackBar.show(
          context,
          message: 'Google Sign-In failed. Please try again.',
          type: SnackBarType.error,
        );
        return;
      }
      _hideLoading();
      CustomSnackBar.show(
        context,
        message: 'Google account connected successfully!',
        type: SnackBarType.success,
      );
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;
      _hideLoading();
      CustomSnackBar.show(
        context,
        message: 'Something went wrong. Please try again.',
        type: SnackBarType.error,
      );
    } finally {
      _hideLoading();

      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }
}