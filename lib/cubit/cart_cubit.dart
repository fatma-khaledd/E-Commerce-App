import 'package:e_commerce/cubit/cart_states.dart';
import 'package:e_commerce/services/api_service.dart';
import 'package:e_commerce/services/cart_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/product_data.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit(super.initialState);

  Future<void> loadCart() async {
    emit(CartLoading());
    try {
      var cart = await CartService.getCart();
      var allProducts = await ApiService.getProducts();
      List<Product> productsInCart = allProducts
          .where((p) => cart.contains(p.id))
          .toList();
          
      emit(CartLoaded(productsInCart));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> addToCart(String productId) async {
    await CartService.addToCart(productId);
    loadCart();
  }

  Future<void> removeFromCart(String productId) async {
    await CartService.removeFromCart(productId);
    loadCart();
  }

}
