import 'package:flutter/material.dart';
import '../data/api_service.dart';
import '../data/product_data.dart';
import '../data/wishlist_service.dart';
import '../data/cart_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late TabController _tabController;
  final List<String> myCategories = ["Bags", "Hoodies", "Shoes"];
  List categories = [];
  List<Product> currentProducts = [];
  List<bool> isPressed = [];
  List<bool> isInCart = [];
Future<void> loadStates(List<Product> products) async {
  List<String> wishlistIds = await WishlistService.getWishlist();
  List<String> cartIds = await CartService.getCart();
  setState(() {
    isPressed = products.map((p) => wishlistIds.contains(p.id)).toList();
    isInCart = products.map((p) => cartIds.contains(p.id)).toList();
  });
}
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: myCategories.length, vsync: this);

    // start with bags
    ApiService.getProductsByCategory('products', 'bags').then((List<Product> data) {
      setState(() {
        currentProducts = data;
      });
 loadStates(data);     });

    ApiService.getCategories().then((data) {
      setState(() {
        categories = data;
      });

      _tabController.addListener(() {
        if (!_tabController.indexIsChanging) {
          if (_tabController.index == 0) {
            ApiService.getProductsByCategory('products', 'bags').then((List<Product> data) {
              setState(() {
                currentProducts = data;
              });
 loadStates(data);});
          }
          if (_tabController.index == 1) {
            ApiService.getProductsByCategory('Hoodies', 'hoodies').then((List<Product> data) {
              setState(() {
                currentProducts = data;
              });
loadStates(data);             });
          }
          if (_tabController.index == 2) {
            ApiService.getProductsByCategory('Hoodies', 'shoes').then((List<Product> data) {
              setState(() {
                currentProducts = data;
              });
loadStates(data);             });
          }
        }
      });
    }).catchError((error) {
      print('Error: $error');
    });
  }
Future<void> loadCartState(List<Product> products) async {
  List<String> ids = await CartService.getCart();
  setState(() {
    isInCart = products.map((p) => ids.contains(p.id)).toList();
  });
}
  Future<void> loadWishlistState(List<Product> products) async {
    List<String> ids = await WishlistService.getWishlist();
    setState(() {
      isPressed = products.map((p) => ids.contains(p.id)).toList();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: myCategories.map((name) => Tab(text: name)).toList(),
          labelColor: Colors.purple,
        ),
        Expanded(
          child: currentProducts.isEmpty || isPressed.length != currentProducts.length || isInCart.length != currentProducts.length
      ? Center(child: CircularProgressIndicator())
      : GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                  itemCount: currentProducts.length,
                  itemBuilder:  (BuildContext context, int i) {
  if (i >= isPressed.length || i >= isInCart.length) {
    return Container();
  }
                    return Padding(
                      padding: const EdgeInsets.all(8),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Image.network(
                              currentProducts[i].thumbnail,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
  bottom: 8,
  right: 8,
  child: IconButton(
    onPressed: () async {
      await CartService.addToCart(currentProducts[i].id);
    },
    icon: Icon(
      isInCart[i] ? Icons.shopping_cart : Icons.shopping_cart_outlined,
  color: Colors.white,
    ),
  ),
),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: IconButton(
                              onPressed: () async {
                                if (isPressed[i]) {
                                  await WishlistService.removeFromWishlist(currentProducts[i].id);
                                } else {
                                  await WishlistService.addToWishlist(currentProducts[i].id);
                                }
                                setState(() {
                                  isPressed[i] = !isPressed[i];
                                });
                              },
                              icon: Icon(
                                isPressed[i] ? Icons.favorite : Icons.favorite_border,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}