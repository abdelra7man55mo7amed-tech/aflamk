import 'package:flutter/material.dart';
class AuthInputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final Color backgroundColor;
  final Color hintColor;
  const AuthInputField({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType,
    this.backgroundColor = const Color(0xFF303034),
    this.hintColor = const Color(0xFF55545C),
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 39,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        cursorColor: const Color(0xFFFF0018),
        style: const TextStyle(
          color: Color(0xFFF5F5F7),
          fontSize: 10,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: hintColor,
            fontSize: 12,
          ),
          prefixIcon: Icon(
            icon,
            color: const Color(0xFFB9B8C0),
            size: 16,
          ),
          suffixIcon: suffixIcon,
          prefixIconConstraints: const BoxConstraints(minWidth: 35),
          suffixIconConstraints: const BoxConstraints(minWidth: 35),
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
          border: InputBorder.none,
        ),
      ),
    );
  }
}