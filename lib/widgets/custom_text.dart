import 'package:flutter/widgets.dart';

class CustomText extends StatelessWidget {
  final String data;
  final double fontSize;
  final bool isBold;
  final Color textColor;
  const CustomText({
    super.key,
    required this.data,
    required this.fontSize,
    required this.isBold, 
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        data,
        style: TextStyle(
          color:textColor,
         fontWeight: (isBold) ? FontWeight.bold: FontWeight.normal,
         fontSize: fontSize,
        ),
      ),
    );
  }
}
