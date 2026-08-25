import 'package:e_commerce/cubit/cart_cubit.dart';
import 'package:e_commerce/cubit/cart_states.dart';
import 'package:e_commerce/cubit/wishlist_cubit.dart';
import 'package:e_commerce/cubit/wishlist_states.dart';
import 'package:e_commerce/services/wishlist_service.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/widgets/custom_image.dart';
import 'package:e_commerce/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductPage extends StatelessWidget {
  final String thumbnail;
  final String productTitle;
  final double productPrice;
  final String description;
  final String productCategory;
  final double fontSize = 20;
  final String id;

  const ProductPage({
    super.key,
    required this.thumbnail,
    required this.productTitle,
    required this.productPrice,
    required this.description,
    required this.productCategory,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    double iconSize = 25;
    return Scaffold(
      body: Column(
        spacing: 5,
        children: [
          AspectRatio(
            aspectRatio:0.77,
            child: CustomImage( thumbnail: thumbnail,)),

          Padding(
            padding: const EdgeInsets.all(25),
            child: CustomText(
              data: description,
              fontSize: fontSize,
              textColor: AppColors.purple,
              isBold: true,
            ),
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
          BlocBuilder<WishlistCubit, WishlistStates>(
            builder: (context, state) {
              bool isInWishlist =
                  state is WishlistLoaded &&
                  state.products.any((p) => p.id == id);
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  spacing: 25,
                  children: [
                    IconButton(
                      onPressed: () {
                        if (isInWishlist) {
                          context.read<WishlistCubit>().removeFromWishlist(id);
                        } else {
                          context.read<WishlistCubit>().addToWishlist(id);
                        }
                      },
                      icon: Icon(
                        isInWishlist
                            ? Icons.favorite
                            : Icons.favorite_border_outlined,
                        color: AppColors.red,
                        size: iconSize,
                      ),
                    ),
                    BlocBuilder<CartCubit, CartState>(
                      builder: (context, cartState) {
                        bool isInCart =
                            cartState is CartLoaded &&
                            cartState.products.any((p) => p.id == id);
                        return IconButton(
                          icon: Icon(
                            isInCart
                                ? Icons.shopping_cart
                                : Icons.shopping_cart_outlined,
                            color: AppColors.deepGrey,
                            size: iconSize,
                          ),
                          onPressed: () {
                            if (isInCart) {
                              context.read<CartCubit>().removeFromCart(id);
                            } else {
                              context.read<CartCubit>().addToCart(id);
                            }
                          },
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          ),
          IconButton.filled(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_circle_left_outlined),
          ),
        ],
      ),
    );
  }
}
