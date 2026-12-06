import 'package:aflamk/core/screens/login_screen.dart';
import 'package:aflamk/core/screens/register_screen.dart';
import 'package:aflamk/core/widgets/collectionPage.dart';
import 'package:aflamk/core/widgets/discover_page.dart';
import 'package:aflamk/core/widgets/movieDetail.dart';
import 'package:aflamk/core/widgets/onboardingButton.dart';
import 'package:aflamk/core/widgets/onboardingHeader.dart';
import 'package:aflamk/core/widgets/onboarding_indeicator.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});
  @override
  State<Onboarding> createState() => _CineScopeOnboardingScreenState();
}

class _CineScopeOnboardingScreenState extends State<Onboarding> {
  late final PageController _pageController;
  int _currentPage = 0;
  static const int _totalPages = 3;
  static const Color backgroundColor = Color(0xFF111114);
  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _finishOnboarding();
    }
  }
  void _skipOnboarding() {
    _pageController.animateToPage(
      _totalPages - 1,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOutCubic,
    );
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }
  Future<void> _finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboardingCompleted', true);
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const RegisterScreen()),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            OnboardingHeader(onSkip: _skipOnboarding),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                children: const [
                  DiscoverPage(),
                  MovieDetailsPage(),
                  CollectionPage(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: [
                  OnboardingPageIndicator(
                    currentPage: _currentPage,
                    totalPages: _totalPages,
                  ),
                  const SizedBox(height: 16),
                  OnboardingButton(
                    label: _currentPage == 2 ? 'Get Started' : 'Continue',
                    icon: _currentPage == 2
                        ? Icons.auto_awesome
                        : Icons.arrow_forward,
                    onPressed: _nextPage,
                  ),
                  const SizedBox(height: 12),
                  if (_currentPage == 0)
                    const Text(
                      'FREE 14-DAY PREMIERE PASS • CANCEL ANYTIME',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF806C70),
                        fontSize: 8,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.8,
                      ),
                    ),
                  if (_currentPage == 2)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Already have an account? ',
                          style: TextStyle(
                            color: Color(0xFFB49FA2),
                            fontSize: 10,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(
                                builder: (context) => LoginScreen(),
                              ),
                              (route) => false,
                            );
                          },
                          child: Text(
                            'Sign In',
                            style: TextStyle(
                              color: Color(0xFFE9D7D9),
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
