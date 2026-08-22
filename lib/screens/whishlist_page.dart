import 'package:e_commerce/cubit/wishlist_cubit.dart';
import 'package:e_commerce/cubit/wishlist_states.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/widgets/custom_text.dart';
import 'package:e_commerce/widgets/product_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WishlistCubit, WishlistStates>(
      builder: (BuildContext context, state) {
        if (state is WishlistLoading) {
          return CircularProgressIndicator.adaptive();
        } else if (state is WishlistLoaded) {
          if (state.products.isEmpty) {
            return CustomText(
              data: 'The Wishlist is Empty',
              fontSize: 25,
              isBold: true,
              textColor: AppColors.purple,
            );
          }
          return GridView.builder(
            itemCount: state.products.length,
            itemBuilder: (BuildContext context, int index) {
              return ProductButton(
                thumbnail: state.products[index].thumbnail,
                title: state.products[index].title,
                price: state.products[index].price,
                description: state.products[index].description,
                category: state.products[index].category,
                id: state.products[index].id,
              );
            },
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
          );
        } else if (state is WishlistError) {
          return CustomText(
            data: 'Error: ${state.message}',
            fontSize: 30,
            isBold: true,
            textColor: AppColors.red,
          );
        } else {
          return Container();
        }
      },
    );
  }
}
