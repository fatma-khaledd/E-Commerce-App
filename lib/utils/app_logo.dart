import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double fontSize;
  const AppLogo({super.key,required this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Text(
      'ZaHra',
      style: TextStyle(
        fontFamily: 'Castellar',
        fontSize: 33.5,
        fontWeight: FontWeight.bold,
        fontStyle: FontStyle.italic,
        color: AppColors.white,
      ),
    );
  }
}
