import 'package:e_commerce/cubit/wishlist_cubit.dart';
import 'package:e_commerce/screens/product_page.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductButton extends StatefulWidget {
  final String thumbnail;
  final String title;
  final double price;
  final String description;
  final String category;
  final String id;
  const ProductButton({
    super.key,
    required this.thumbnail,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.id,
  });

  @override
  State<ProductButton> createState() => _ProductButtonState();
}

class _ProductButtonState extends State<ProductButton> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          icon: Image.network(widget.thumbnail, fit: BoxFit.cover),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductPage(
                thumbnail: widget.thumbnail,
                productTitle: widget.title,
                productPrice: widget.price,
                description: widget.description,
                productCategory: widget.category,
              ),
            ),
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: IconButton(
            icon: Icon(
              isPressed ? Icons.favorite : Icons.favorite_border,
              color: AppColors.red,
            ),
            onPressed: () {
              context.read<WishlistCubit>().removeFromWishlist(widget.id);
            },
          ),
        ),
      ],
    );
  }
}
