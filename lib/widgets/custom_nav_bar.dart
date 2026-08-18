import 'package:e_commerce/screens/cart_page.dart';
import 'package:e_commerce/screens/home_page.dart';
import 'package:e_commerce/screens/whishlist_page.dart';
import 'package:flutter/material.dart';

class CustomNavBar extends StatefulWidget {
  int selectedIndex = 0;
  final List<Widget> pages = [HomePage(), WishlistPage(), CartPage()];
  CustomNavBar({super.key});

  @override
  State<CustomNavBar> createState() => _CustomNavBarState();
}

class _CustomNavBarState extends State<CustomNavBar> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
