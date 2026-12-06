import 'package:flutter/material.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;
  const AuthHeader({
    required this.title,
    required this.subtitle,
    required this.image,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(image, width: 60, height: 60),
        SizedBox(height: 20),
        Text(
          title,
          style: TextStyle(
            color: Color(0xffE4E1E7),
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 10),
        Text(
          subtitle,
          style: TextStyle(
            color: Color(0xffC5C5D6),
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
