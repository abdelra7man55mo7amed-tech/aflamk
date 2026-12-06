import 'package:flutter/material.dart';

class SocialButton extends StatelessWidget {
  final String title;
  final Widget icon;
  final VoidCallback onTap;
  final double height;
  final double borderRadius;
  const SocialButton({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.height = 31,
    this.borderRadius = 7,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF303034),
          foregroundColor: const Color(0xFFF5F5F7),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(width: 7),
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}