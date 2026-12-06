import 'package:aflamk/core/screens/home_screen.dart';
import 'package:aflamk/core/screens/onboarding.dart';
import 'package:aflamk/core/screens/register_screen.dart';
import 'package:aflamk/core/widgets/loading.dart';
import 'package:aflamk/core/widgets/splashDot.dart';
import 'package:aflamk/core/widgets/textSplashScreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen>
  with TickerProviderStateMixin {
  static const Color red = Color(0xFFE50914);
  static const Color bg = Color(0xFF121216);
  late final AnimationController _progress;
  late final AnimationController _glow;
  @override
@override
void initState() {
  super.initState();
  _progress = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
  )..forward();
  _glow = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat(reverse: true);
  _checkOnboarding();
}
Future<void> _checkOnboarding() async {
  await Future.delayed(const Duration(seconds: 2));
  final prefs = await SharedPreferences.getInstance();
  final bool onboardingCompleted =
      prefs.getBool('onboardingCompleted') ?? false;
  final user = FirebaseAuth.instance.currentUser;
  if (!mounted) return;
  await LoadingDialog.show(
    context: context,
    message: 'Preparing your cinema experience...',
  );

  if (!mounted) return;
  Widget destination;
  if (!onboardingCompleted) {
    destination = Onboarding();
  } else if (user != null) {
    destination = HomeScreen();
  } else {
    destination = RegisterScreen();
  }
  LoadingDialog.hide(context);
  if (!mounted) return;
  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute(builder: (context) => destination),
    (route) => false,
  );
}
  @override
  void dispose() {
    _progress.dispose();
    _glow.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1C1C21),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Splashdot(),
                      SizedBox(width: 8),
                      Textsplashscreen(
                        title: "PRIVATE SCREENING ROOM",
                        color: Color(0xffE9BCB6),
                        size: 12,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 320,
                    height: 320,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        AnimatedBuilder(
                          animation: _glow,
                          builder: (_, __) {
                            final t = 0.75 + (_glow.value * 0.25);
                            return Container(
                              width: 320,
                              height: 320,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    red.withOpacity(0.35 * t),
                                    red.withOpacity(0.12 * t),
                                    Colors.transparent,
                                  ],
                                  stops: const [0.0, 0.5, 1.0],
                                ),
                              ),
                            );
                          },
                        ),
                        // Your logo image
                        Image.asset(
                          'assets/imgs/logo.png',
                          width: 155,
                          height: 155,
                          fit: BoxFit.contain,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 8,
                      ),
                      children: [
                        TextSpan(
                          text: 'Aflamk',
                          style: TextStyle(color: Color(0xFFEDEDED)),
                        ),
                        TextSpan(
                          text: 'SCOPE',
                          style: TextStyle(color: red),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Textsplashscreen(title: "DISCOVER. EXPLORE. EXPERIENCE.", color: Color(0xffE9BCB6), size: 15),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Splashdot(),
                      SizedBox(width: 6),
                      Textsplashscreen(title: "DOLBY VISION • ATMOS", color: Color(0xffAF8782), size: 12),
                      SizedBox(width: 6),
                      Splashdot()
                    ],
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(32, 0, 32, 40),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: red,
                            backgroundColor: Color(0x33E50914),
                          ),
                        ),
                        SizedBox(width: 10),
                        Textsplashscreen(title: 'CALIBRATING CINEMA FEED...', color: Color(0xffE4E1E7), size: 12)
                      ],
                    ),
                    const SizedBox(height: 12),
                    AnimatedBuilder(
                      animation: _progress,
                      builder: (_, __) => ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: _progress.value,
                          minHeight: 3,
                          color: red,
                          backgroundColor: const Color(0xFF2A2A30),
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    Textsplashscreen(title: "V2.4.0 • 4K HDR PROJECTION READY", color: Color(0xffAF8782), size: 12)
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}