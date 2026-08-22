import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppLogo extends StatelessWidget {
  final double fontSize;
  const AppLogo({super.key, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Text(
        'Z a H r a',
        style: GoogleFonts.pacifico(
          fontSize: 35,
          fontWeight: FontWeight.bold,
          fontStyle: FontStyle.italic,
          color: AppColors.white,
          textStyle: TextStyle(fontStyle: FontStyle.italic),
          wordSpacing: 0.25
        ),
    );
  }
}
