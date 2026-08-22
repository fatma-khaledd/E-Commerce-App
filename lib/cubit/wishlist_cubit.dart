import 'package:e_commerce/cubit/wishlist_states.dart';
import 'package:e_commerce/data/product_data.dart';
import 'package:e_commerce/services/api_service.dart';
import 'package:e_commerce/services/wishlist_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishlistCubit extends Cubit<WishlistStates> {
  WishlistCubit(super.initialState);
  int numOfProducts = 0;
  Future<void> loadWishlist() async {
    emit(WishlistLoading());
    try {
      var wishlist = await WishlistService.getWishlist();
      var allProducts = await ApiService.getProducts();
      List<Product> productsInWishlist = allProducts
          .where((p) => wishlist.contains(p.id))
          .toList();
      emit(WishlistLoaded(productsInWishlist));
    } catch (e) {
      emit(WishlistError(e.toString()));
    }
  }

  Future<void> addToWishlist(String productId) async {
    await WishlistService.addToWishlist(productId);
    loadWishlist();
    numOfProducts++;
  }

  Future<void> removeFromWishlist(String productId) async {
    await WishlistService.removeFromWishlist(productId);
    loadWishlist();
    numOfProducts--;
  }

  void whenEmptyWishlist() {
    emit(EmptyWishlist());
  }
}
