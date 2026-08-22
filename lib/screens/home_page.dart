import 'package:cached_network_image_plus/flutter_cached_network_image_plus.dart';
import 'package:e_commerce/cubit/home_states.dart';
import 'package:e_commerce/widgets/custom_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/home_cubit.dart';
import '../cubit/cart_cubit.dart';
import '../cubit/cart_states.dart';
import '../cubit/wishlist_cubit.dart';
import '../cubit/wishlist_states.dart';
import '../data/product_data.dart';
import '../utils/app_colors.dart';
import '../widgets/custom_text.dart';
import 'product_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;

  void _setupTabController(List<String> categories, HomeCubit cubit) {
    if (_tabController != null) return;
    _tabController = TabController(length: categories.length, vsync: this);
    _tabController!.addListener(() {
      if (!_tabController!.indexIsChanging) {
        cubit.changeCategory(categories[_tabController!.index]);
      }
    });
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) {
        HomeCubit cubit = HomeCubit();
        cubit.loadHome();
        return cubit;
      },
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is HomeError) {
            return CustomText(
              data: 'Error: ${state.message}',
              fontSize: 20,
              isBold: true,
              textColor: AppColors.red,
            );
          } else if (state is HomeLoaded) {
            _setupTabController(state.categories, context.read<HomeCubit>());
            return Column(
              children: [
                TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  labelColor: AppColors.purple,
                  tabs: state.categories
                      .map((name) => Tab(text: name))
                      .toList(),
                ),
                Expanded(
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                        ),
                    itemCount: state.products.length,
                    itemBuilder: (BuildContext context, int index) {
                      Product product = state.products[index];
                      return 
                      // Padding(
                      //   padding: const EdgeInsets.all(4),
                      //   child: 
                        AspectRatio(
                          aspectRatio: 1,
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: IconButton(
                                  icon: CustomImage(thumbnail: product.thumbnail),
                                  onPressed: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ProductPage(
                                        thumbnail: product.thumbnail,
                                        productTitle: product.title,
                                        productPrice: product.price,
                                        description: product.description,
                                        productCategory: product.category,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 8,
                                right: 8,
                                child: BlocBuilder<CartCubit, CartState>(
                                  builder: (context, cartState) {
                                    bool isInCart =
                                        cartState is CartLoaded &&
                                        cartState.products.any(
                                          (p) => p.id == product.id,
                                        );
                                    return IconButton(
                                      icon: Icon(
                                        isInCart
                                            ? Icons.shopping_cart
                                            : Icons.shopping_cart_outlined,
                                        color: AppColors.deepGrey,
                                      ),
                                      onPressed: () {
                                        if (isInCart) {
                                          context
                                              .read<CartCubit>()
                                              .removeFromCart(product.id);
                                        } else {
                                          context.read<CartCubit>().addToCart(
                                            product.id,
                                          );
                                        }
                                      },
                                    );
                                  },
                                ),
                              ),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: BlocBuilder<WishlistCubit, WishlistStates>(
                                  builder: (context, wishlistState) {
                                    bool isInWishlist =
                                        wishlistState is WishlistLoaded &&
                                        wishlistState.products.any(
                                          (p) => p.id == product.id,
                                        );
                                    return IconButton(
                                      icon: Icon(
                                        isInWishlist
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: AppColors.red,
                                      ),
                                      onPressed: () {
                                        if (isInWishlist) {
                                          context
                                              .read<WishlistCubit>()
                                              .removeFromWishlist(product.id);
                                        } else {
                                          context
                                              .read<WishlistCubit>()
                                              .addToWishlist(product.id);
                                        }
                                      },
                                    );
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
          } else {
            return Container();
          }
        },
      ),
    );
  }
}
