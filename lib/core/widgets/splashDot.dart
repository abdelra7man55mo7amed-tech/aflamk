import 'package:flutter/material.dart';

class Splashdot extends StatelessWidget {
  const Splashdot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 4,
      height: 4,
      decoration: const BoxDecoration(
        color: Color(0xFFE50914),
        shape: BoxShape.circle,
      ),
    );
  }
}
