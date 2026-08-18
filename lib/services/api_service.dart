import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/product_data.dart';

class ApiService {
  static Future<List<Product>> getProducts() async {
    List<Product> result = [];

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('products')
          .get();
      for (var i in snapshot.docs) {
        result.add(Product.fromJson(i.data(), i.id));
      }
      return result;
    } on FirebaseException catch (e) {
      throw e.code;
    }
  }

  static Future<List<String>> getCategories() async {

    final List<Product> allProducts = await getProducts();
    Set<String> c = {};
    for (Product i in allProducts) {
      c.add(i.category);
    }
    return c.toList();
  }

  static Future<List<Product>> getProductsByCategory(String category) async {
    final List<Product> result = [];
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('products')
          .where('category', isEqualTo: category)
          .get();
      for (var i in snapshot.docs) {
        result.add(Product.fromJson(i.data(), i.id));
      }
      return result;
    } on FirebaseException catch (e) {
      throw e.code;
    }

  }
}
