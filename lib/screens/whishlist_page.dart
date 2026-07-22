import 'package:flutter/material.dart';
import '../data/wishlist_service.dart';
import '../data/product_data.dart';
import '../data/api_service.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistState();
}

class _WishlistState extends State<WishlistPage> {
  List<String> wishlistIds = [];
  List<Product> wishlistProducts = [];

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    loadWishlist();
  }

  Future<void> loadWishlist() async {
    List<String> ids = await WishlistService.getWishlist();
    List<Product> allProducts = await ApiService.getProducts('products');
    List<Product> allHoodies = await ApiService.getProducts('Hoodies');
    List<Product> all = [...allProducts, ...allHoodies];
    List<Product> result = all.where((p) => ids.contains(p.id)).toList();

    setState(() {
      wishlistIds = ids;
      wishlistProducts = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return wishlistProducts.isEmpty
        ? Center(child: Text('Wishlist is Empty'))
        : GridView.builder(
            padding: EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            itemCount: wishlistProducts.length,
            itemBuilder: (context, i) {
              return Padding(
                padding: const EdgeInsets.all(8),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.network(
                        wishlistProducts[i].thumbnail,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: IconButton(
                        onPressed: () async {
                          await WishlistService.removeFromWishlist(
                              wishlistProducts[i].id);
                          loadWishlist();
                        },
                        icon: Icon(
                          Icons.favorite,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
  }
}