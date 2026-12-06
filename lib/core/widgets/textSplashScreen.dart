import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Textsplashscreen extends StatelessWidget {
  final Color color;
  final String title;
  final double size;
  const Textsplashscreen({
    super.key,
    required this.title,
    required this.color,
    required this.size,
  });
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontFamily: GoogleFonts.spaceGrotesk().fontFamily,
        color: color,
        fontWeight: FontWeight.w600,
        fontSize: size,
      ),
    );
  }
}
