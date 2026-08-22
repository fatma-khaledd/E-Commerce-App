import 'package:e_commerce/data/product_data.dart';

abstract class WishlistStates{}

class WishlistLoading extends WishlistStates {}

class WishlistLoaded extends WishlistStates {
  final List<Product> products;
  WishlistLoaded(this.products);
}

class WishlistError extends WishlistStates {
  final String message;
  WishlistError(this.message);
}

class EmptyWishlist extends WishlistStates{

}