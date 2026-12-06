import 'package:flutter/material.dart';
class AuthLabel extends StatelessWidget {
  final String text;
  const AuthLabel(this.text, {super.key});
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFFBDBBC3),
        fontSize: 15,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}