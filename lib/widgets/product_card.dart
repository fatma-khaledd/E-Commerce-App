import 'package:e_commerce/cubit/cart_cubit.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductCard extends StatelessWidget {
  final String image;
  final String id;
  final String title;
  final double price;
  const ProductCard({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.network(image),
        title: Text(title),
        subtitle: Text('$price'),
        trailing: IconButton(
          icon: Icon(Icons.delete, color: AppColors.red),
          onPressed: () {
            context.read<CartCubit>().removeFromCart(id);
          },
        ),
      ),
    );
  }
}
