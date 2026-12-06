import 'package:flutter/material.dart';
class AuthFooterLink extends StatelessWidget {
  final String text;
  final String actionText;
  final VoidCallback? onTap;

  const AuthFooterLink({
    super.key,
    required this.text,
    required this.actionText,
    this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: text,
              style: const TextStyle(
                color: Color(0xFF929198),
                fontSize: 14,
              ),
            ),
            TextSpan(
              text: actionText,
              style: const TextStyle(
                color: Color(0xFFFF0018),
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}