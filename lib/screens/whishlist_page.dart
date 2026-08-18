import 'package:e_commerce/data/product_data.dart';
import 'package:e_commerce/services/api_service.dart';
import 'package:e_commerce/services/wishlist_service.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});
  static Future<void> loadWishlist() async {
    var wishList = await WishlistService.getWishlist();
    var allProducts = await ApiService.getProducts();
    List<Product> productsInWishlist = allProducts
        .where((p) => wishList.contains(p.id))
        .toList();
    //wishlist state will handled with cubit
  }

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
