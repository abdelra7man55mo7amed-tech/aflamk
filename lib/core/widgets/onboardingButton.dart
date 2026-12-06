
import 'package:flutter/material.dart';

class OnboardingButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const OnboardingButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  static const Color primaryRed = Color(0xFFED0012);
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryRed,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),

            const SizedBox(width: 7),

            Icon(icon, size: 18),
          ],
        ),
      ),
    );
  }
}