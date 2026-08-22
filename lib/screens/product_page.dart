import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/widgets/custom_text.dart';
import 'package:flutter/widgets.dart';

class ProductPage extends StatelessWidget {
  final String thumbnail;
  final String productTitle;
  final double productPrice;
  final String description;
  final String productCategory;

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
    return Expanded(
      child: Column(
        spacing: 15,
        children: [
          Image.network(thumbnail),
          CustomText(data:productTitle, fontSize: 15,  textColor: AppColors.black, isBold: false,),
          CustomText(data:description, fontSize: 15,  textColor: AppColors.black, isBold: false,),
          CustomText(data:productPrice.toString(), fontSize: 15,  textColor: AppColors.black, isBold: false,),
          CustomText(data:'Category:$productCategory', fontSize: 15,  textColor: AppColors.black, isBold: false,),
          
        ],
      ),
    );
  }
}
