import 'package:e_commerce/cubit/cart_cubit.dart';
import 'package:e_commerce/cubit/cart_states.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/widgets/custom_text.dart';
import 'package:e_commerce/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartLoading) {
            return CircularProgressIndicator.adaptive();
          } else if (state is CartError) {
            return CustomText(
              data: 'Error: ${state.message}',
              fontSize: 30,
              isBold: true,
              textColor: AppColors.red,
            );
          } else if (state is CartLoaded) {
            // if (state.products.isEmpty) {
            //   return CustomText(
            //     data: 'The Cart is Empty',
            //     fontSize: 25,
            //     isBold: true,
            //     textColor: AppColors.purple,
            //   );
            // }
            double total = state.products.fold(
              0,
              (sum, product) => sum + product.price,
            );

            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: state.products.length,
                    itemBuilder: (BuildContext context, int index) {
                      return ProductCard(
                        image: state.products[index].thumbnail,
                        title: state.products[index].title,
                        price: state.products[index].price,
                        id: state.products[index].id,
                      );
                    },
                  ),
                ),
                CustomText(
                  data: 'Total: \$${total.toStringAsFixed(2)}',
                  fontSize: 18,
                  isBold: true,
                  textColor: AppColors.red,
                ),
              ],
            );
          } else {
            return Container();
          }
        },
      
    );
  }
}
