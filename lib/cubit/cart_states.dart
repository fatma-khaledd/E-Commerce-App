import 'package:e_commerce/data/product_data.dart';

abstract class CartState {}
class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<Product> products;
  CartLoaded(this.products);
}

class CartError extends CartState {
  final String message;
  CartError(this.message);
}


