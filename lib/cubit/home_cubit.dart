import 'package:e_commerce/cubit/home_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/api_service.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeLoading());

  List<String> _categories = [];

  Future<void> loadHome() async {
    emit(HomeLoading());
    try {
      _categories = await ApiService.getCategories();
      var products = await ApiService.getProductsByCategory(_categories[0]);
      emit(HomeLoaded(_categories, products));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> changeCategory(String category) async {
    emit(HomeLoading());
    try {
      var products = await ApiService.getProductsByCategory(category);
      emit(HomeLoaded(_categories, products));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}