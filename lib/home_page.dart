import 'package:e_commerce/screens/product_page.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../data/product_data.dart';
import '../services/wishlist_service.dart';
import '../services/cart_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late TabController _tabController;
  dynamic allCategories = ApiService.getCategories();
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
    _tabController = TabController(length: allCategories.length, vsync: this);

    // start with bags
    ApiService.getProductsByCategory('products').then((List<Product> data) {
      setState(() {
        currentProducts = data;
      });
      loadStates(data);
    });

    ApiService.getCategories()
        .then((data) {
          setState(() {
            categories = data;
          });

          _tabController.addListener(() {
            if (!_tabController.indexIsChanging) {
              if (_tabController.index == 0) {
                ApiService.getProductsByCategory('products').then((
                  List<Product> data,
                ) {
                  setState(() {
                    currentProducts = data;
                  });
                  loadStates(data);
                });
              }
              if (_tabController.index == 1) {
                ApiService.getProductsByCategory('Hoodies').then((
                  List<Product> data,
                ) {
                  setState(() {
                    currentProducts = data;
                  });
                  loadStates(data);
                });
              }
              if (_tabController.index == 2) {
                ApiService.getProductsByCategory('Hoodies').then((
                  List<Product> data,
                ) {
                  setState(() {
                    currentProducts = data;
                  });
                  loadStates(data);
                });
              }
            }
          });
        })
        .catchError((error) {
          throw ('Error: $error');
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
          tabs: allCategories.map((name) => Tab(text: name)).toList(),
          labelColor: AppColors.purple,
        ),
        Expanded(
          child:
              currentProducts.isEmpty ||
                  isPressed.length != currentProducts.length ||
                  isInCart.length != currentProducts.length
              ? Center(child: CircularProgressIndicator())
              : GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                  itemCount: currentProducts.length,
                  itemBuilder: (BuildContext context, int i) {
                    if (i >= isPressed.length || i >= isInCart.length) {
                      return Container();
                    }
                    return Padding(
                      padding: const EdgeInsets.all(8),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: IconButton(
                              icon: Image.network(
                                currentProducts[i].thumbnail,
                                fit: BoxFit.cover,
                              ),
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ProductPage(
                                    thumbnail: currentProducts[i].thumbnail,
                                    productTitle: currentProducts[i].title,
                                    productPrice: currentProducts[i].price,
                                    description: currentProducts[i].description,
                                    productCategory:currentProducts[i].category,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          Positioned(
                            bottom: 8,
                            right: 8,
                            child: IconButton(
                              icon: Icon(
                                isInCart[i]
                                    ? Icons.shopping_cart
                                    : Icons.shopping_cart_outlined,
                                color: AppColors.white,
                              ),
                              onPressed: () {
                               
                              },
                              
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: IconButton(
                              icon: Icon(
                                isPressed[i]
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: Colors.red,),

                              onPressed: () async {
                                if (isPressed[i]) {
                                  await WishlistService.removeFromWishlist(
                                    currentProducts[i].id,
                                  );
                                } else {
                                  await WishlistService.addToWishlist(
                                    currentProducts[i].id,
                                  );
                                }
                                setState(() {
                                  isPressed[i] = !isPressed[i];
                                });
                              },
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
