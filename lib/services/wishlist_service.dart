import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class WishlistService {
  static String _getUid() {
    String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      throw Exception("User not logged in");
    } else {
      return uid;
    }
  }

  static Future<void> addToWishlist(String productId) async {
    String uid = _getUid();
    try {
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'wishlist': FieldValue.arrayUnion([productId]),
      }, SetOptions(merge: true));
    } on FirebaseException catch (e) {
      throw e.code;
    }
  }

  static Future<void> removeFromWishlist(String productId) async {
    String uid = _getUid();
    try {
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'wishlist': FieldValue.arrayRemove([productId]),
      }, SetOptions(merge: true));
    } on FirebaseException catch (e) {
      throw e.code;
    }
  }

  static Future<List<String>> getWishlist() async {
    String uid = _getUid();
    dynamic wishlist;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();
      final data = doc.data();
      if (data != null) {
        wishlist = List<String>.from(data['wishlist']);
        return wishlist;
      } else {
        return [];
      }
    } on FirebaseException catch (e) {
      throw e.code;
    }
  }

  static Future<bool> isInWishlist(String productId) async {
    final wishlist = await getWishlist();
    return wishlist.contains(productId);
  }
}
