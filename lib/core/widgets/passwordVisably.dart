import 'package:flutter/material.dart';
class PasswordVisibilityButton extends StatelessWidget {
  final bool visible;
  final VoidCallback onTap;
  const PasswordVisibilityButton({
    super.key,
    required this.visible,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Icon(
        visible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        color: const Color(0xFF929198),
        size: 15,
      ),
    );
  }
}