import 'package:aflamk/core/screens/forgetpassword.dart';
import 'package:aflamk/core/screens/home_screen.dart';
import 'package:aflamk/core/screens/register_screen.dart';
import 'package:aflamk/core/services/githup_service.dart';
import 'package:aflamk/core/services/google_services.dart';
import 'package:aflamk/core/widgets/AuthMessage.dart';
import 'package:aflamk/core/widgets/PrimaryButton.dart';
import 'package:aflamk/core/widgets/authCard.dart';
import 'package:aflamk/core/widgets/authCheckbox.dart';
import 'package:aflamk/core/widgets/authFiled.dart';
import 'package:aflamk/core/widgets/authFooter.dart';
import 'package:aflamk/core/widgets/authHeader.dart';
import 'package:aflamk/core/widgets/authLabel.dart';
import 'package:aflamk/core/widgets/authScaffold.dart';
import 'package:aflamk/core/widgets/error_handel.dart';
import 'package:aflamk/core/widgets/loading.dart';
import 'package:aflamk/core/widgets/orAuth.dart';
import 'package:aflamk/core/widgets/passwordVisably.dart';
import 'package:aflamk/core/widgets/socila_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isPasswordVisible = false;
  bool rememberMe = true;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleAuthService _googleAuthService = GoogleAuthService();
  final GitHubAuthService _githubAuthService = GitHubAuthService();
  bool isLoading = false;
  bool isLoadingDialogVisible = false;
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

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
  Widget build(BuildContext context) {
    return AuthScaffold(
      children: [
        const AuthHeader(
          title: 'Welcome Back',
          subtitle: 'Sign in to continue your cinematic journey.',
          image: "assets/imgs/logo.png",
        ),
        const SizedBox(height: 20),
        _buildLoginCard(),
        const SizedBox(height: 11),
        AuthFooterLink(
          text: "Don't have an account? ",
          actionText: 'Sign Up',
          onTap: () {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => RegisterScreen()),
              (route) => false,
            );
          },
        ),
        const SizedBox(height: 7),
        const Text(
          '© END-TO-END ENCRYPTED SYNC',
          style: TextStyle(
            color: Color(0xFF77757D),
            fontSize: 8,
            letterSpacing: 0.4,
          ),
        ),
      ],
    );
  }

  Widget _buildLoginCard() {
    return AuthCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              AuthLabel('Email Address'),
              Text(
                'REQUIRED',
                style: TextStyle(
                  color: Color(0xFF65585C),
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          AuthInputField(
            controller: emailController,
            hint: 'ex: tamer@cinema.com',
            icon: Icons.mail_outline_rounded,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const AuthLabel('Password'),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => ForgotPasswordScreen()));
                },
                child: const Text(
                  'Forgot?',
                  style: TextStyle(
                    color: Color(0xFFFF0018),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          AuthInputField(
            controller: passwordController,
            hint: '••••••••••••',
            icon: Icons.lock_outline_rounded,
            obscureText: !isPasswordVisible,
            suffixIcon: PasswordVisibilityButton(
              visible: isPasswordVisible,
              onTap: () {
                setState(() {
                  isPasswordVisible = !isPasswordVisible;
                });
              },
            ),
          ),
          const SizedBox(height: 11),
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    rememberMe = !rememberMe;
                  });
                },
                child: Row(
                  children: [
                    AuthCheckbox(value: rememberMe),
                    const SizedBox(width: 7),
                    const Text(
                      'Remember me',
                      style: TextStyle(color: Color(0xFF929198), fontSize: 9),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Container(
                width: 5,
                height: 5,
                decoration: const BoxDecoration(
                  color: Color(0xFFFF0018),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 4),
              const Text(
                'CLOUD SYNC',
                style: TextStyle(
                  color: Color(0xFFB0AFB5),
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          PrimaryButton(
            onPressed: _login,
            child: isLoading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Sign In',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 5),
                      Icon(Icons.arrow_forward_rounded, size: 14),
                    ],
                  ),
          ),
          const SizedBox(height: 12),
          const OrDivider(),
          const SizedBox(height: 10),
          SocialButton(
            title: 'Continue with Google',
            icon: FaIcon(FontAwesomeIcons.google),
            onTap: _onGoogleSignIn,
          ),
          const SizedBox(height: 6),
          SocialButton(
            title: 'Continue with Gethub',
            icon: FaIcon(FontAwesomeIcons.github),
            onTap: _onGitHubSignIn,
          ),
        ],
      ),
    );
  }
  Future<void> _login() async {
    if (isLoading) return;
    final email = emailController.text.trim();
    final password = passwordController.text;
    if (email.isEmpty) {
      CustomSnackBar.show(
        context,
        message: 'Please enter your email address.',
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
    final emailRegex = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');
    if (!emailRegex.hasMatch(email)) {
      CustomSnackBar.show(
        context,
        message: 'Please enter a valid email address.',
        type: SnackBarType.warning,
      );
      return;
    }
    setState(() {
      isLoading = true;
    });
    try {
      await _showLoading('Signing in...');
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (!mounted) return;
      if (credential.user != null) {
        _hideLoading();
        CustomSnackBar.show(
          context,
          message: 'Welcome back! Login successful.',
          type: SnackBarType.success,
        );
        await Future.delayed(const Duration(milliseconds: 500));
        if (!mounted) return;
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
        message: 'Welcome! Google login successful.',
        type: SnackBarType.success,
      );
      await Future.delayed(const Duration(milliseconds: 500));
      if (!mounted) return;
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
  Future<void> _onGitHubSignIn() async {
    if (isLoading) return;
    setState(() {
      isLoading = true;
    });
    try {
      await _showLoading('Connecting to GitHub...');
      final credential = await _githubAuthService.signInWithGitHub();
      if (!mounted) return;
      if (credential.user == null) {
        _hideLoading();
        CustomSnackBar.show(
          context,
          message: 'GitHub Sign-In failed. Please try again.',
          type: SnackBarType.error,
        );
        return;
      }
      _hideLoading();
      CustomSnackBar.show(
        context,
        message: 'Welcome! GitHub login successful.',
        type: SnackBarType.success,
      );
      await Future.delayed(const Duration(milliseconds: 500));
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
        (route) => false,
      );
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
}