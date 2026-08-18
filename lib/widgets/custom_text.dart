import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/widgets.dart';

class CustomText extends StatelessWidget {
  final String data;
  final double fontSize;
  final int fontWeight;
  final Color textColor;
  const CustomText({
    super.key,
    required this.data,
    required this.fontSize,
    required this.fontWeight, 
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      data,
      style: TextStyle(
        color:textColor,
        fontWeight: FontWeight(fontWeight),
      ),
    );
  }
}
