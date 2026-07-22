import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  List<bool> isInCart = [];
  static Future<List<String>> getCart() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList('cart') ?? [];
    
  }

  static Future<void> addToCart(String productId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> cart = prefs.getStringList('cart') ?? [];
    if (!cart.contains(productId)) {
      cart.add(productId);
      await prefs.setStringList('cart', cart);
    }
  }

  static Future<void> removeFromCart(String productId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> cart = prefs.getStringList('cart') ?? [];
    cart.remove(productId);
    await prefs.setStringList('cart', cart);
  }

  // static Future<bool> isInCart(String productId) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   List<String> cart = prefs.getStringList('cart') ?? [];
  //   return cart.contains(productId);
  // }

  static Future<void> clearCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cart');
  }
}