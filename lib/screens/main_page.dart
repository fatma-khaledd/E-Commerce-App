import 'package:e_commerce/screens/cart_page.dart';
import 'package:e_commerce/screens/profile_page.dart';
import 'package:e_commerce/screens/whishlist_page.dart';
import 'package:e_commerce/screens/home_page.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

final List<Widget> pages = [
  HomePage(),
  WishlistPage(),
  ProfilePage(),
  CartPage(),
];

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}



class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text(
          'ZaHra',
          style: TextStyle(
            fontFamily: 'Castellar',
            fontSize: 33.5,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
            color: Colors.white,
          ),
        ),
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
        
      ),
      bottomNavigationBar: GNav(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        rippleColor: Colors.grey, // tab button ripple color when pressed
        hoverColor: Colors.grey, // tab button hover color
        haptic: true, // haptic feedback
        duration: Duration(milliseconds: 250), // tab animation duration
        gap: 8, // the tab button gap between icon and text
        color: Colors.black, // unselected icon color
        activeColor: Colors.white, // selected icon and text color
        tabBackgroundColor: Colors.deepPurple, // selected tab background color
        iconSize: 31,
        padding: EdgeInsetsGeometry.all(22),
        selectedIndex: selectedIndex, 
        onTabChange: (index) {         
         setState(() {
         selectedIndex = index;
    });
  },
        tabs: [
          GButton(
            icon: Icons.home,
            text: 'Home',
          ),
          GButton(
            icon: Icons.favorite_border_sharp,
            text: 'Wishlist',
                ),
          GButton(
            icon: Icons.person,
            text: 'Profile',
              ),
          GButton(
            icon: Icons.shopping_cart_outlined,
            text: 'Cart',
                ),
        ],
      ),
    );
  }
}
