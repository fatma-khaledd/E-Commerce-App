import '../data/product_data.dart';

abstract class HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<String> categories;
  final List<Product> products;
  HomeLoaded(this.categories, this.products);
}

class HomeError extends HomeState {
  final String message;
  HomeError(this.message);
}