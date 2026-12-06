
import 'package:flutter/material.dart';
class OnboardingHeader extends StatelessWidget {
  final VoidCallback onSkip;
  const OnboardingHeader({
    super.key,
    required this.onSkip,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 53,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22),
        child: Row(
          children: [
            const Spacer(),
            const Text(
              'AflamkScope',
              style: TextStyle(
                color: Color(0xFFF0ECEF),
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: onSkip,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF1C191C),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: const Color(0xFF352124),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFED0012)
                          .withOpacity(0.12),
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: const Text(
                  'Skip',
                  style: TextStyle(
                    color: Color(0xFFE9B5B2),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}