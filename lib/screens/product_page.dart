import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class ProductPage extends StatelessWidget {
  final String thumbnail;
  final String productTitle;
  final double productPrice;
  final String description;
  final String productCategory;
  final double fontSize=20;

  const ProductPage({
    super.key,
    required this.thumbnail,
    required this.productTitle,
    required this.productPrice,
    required this.description,
    required this.productCategory,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Expanded(
        child: Column(
          spacing: 15,
          children: [
            Image.network(thumbnail),
            SizedBox(height: 15),
            CustomText(
              data: productTitle,
              fontSize: fontSize,
              textColor: AppColors.purple,
              isBold: true,
            ),
            CustomText(
              data: description,
              fontSize: fontSize,
              textColor: AppColors.purple,
              isBold: true,
            ),
            CustomText(
              data: 'Price: $productPrice',
              fontSize: fontSize,
              textColor: AppColors.purple,
              isBold: true,
            ),
            CustomText(
              data: 'Category: $productCategory',
              fontSize: fontSize,
              textColor: AppColors.purple,
              isBold: true,
            ),
          ],
        ),
      ),
    );
  }
}
