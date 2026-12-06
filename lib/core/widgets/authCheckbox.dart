import 'package:flutter/material.dart';
class AuthCheckbox extends StatelessWidget {
  final bool value;
  final Color uncheckedColor;
  final Color uncheckedBorderColor;
  final Duration duration;

  const AuthCheckbox({
    super.key,
    required this.value,
    this.uncheckedColor = Colors.transparent,
    this.uncheckedBorderColor = const Color(0xFF929198),
    this.duration = Duration.zero,
  });
  @override
  Widget build(BuildContext context) {
    const red = Color(0xFFFF0018);
    return AnimatedContainer(
      duration: duration,
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: value ? red : uncheckedColor,
        borderRadius: BorderRadius.circular(3),
        border: Border.all(
          color: value ? red : uncheckedBorderColor,
        ),
      ),
      child: value
          ? const Icon(
              Icons.check,
              color: Colors.white,
              size: 11,
            )
          : null,
    );
  }
}