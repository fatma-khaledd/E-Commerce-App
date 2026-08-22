import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CartService {
  static String _getUid() {
    String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      throw Exception("User not logged in");
    } else {
      return uid;
    }
  }

  static Future<void> addToCart(String productId) async {
    String uid = _getUid();
    try {
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'cart': FieldValue.arrayUnion([productId]),
      }, SetOptions(merge: true));
    } on FirebaseException catch (e) {
      throw e.code;
    }
  }

  static Future<void> removeFromCart(String productId) async {
    String uid = _getUid();
    try {
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'cart': FieldValue.arrayRemove([productId]),
      }, SetOptions(merge: true));
    } on FirebaseException catch (e) {
      throw e.code;
    }
  }

  static Future<bool> isInCart(String productId) async {
    final cart = await getCart();
    return cart.contains(productId);
  }

  static Future<List<String>> getCart() async {
    String uid = _getUid();
    final List<String> cartList;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();
      final data = doc.data();
      if (data != null) {
        cartList = List<String>.from(['cart']);
        return cartList;
      } else {
        return [];
      }
    } on FirebaseException catch (e) {
      throw e.code;
    }
  }
}
