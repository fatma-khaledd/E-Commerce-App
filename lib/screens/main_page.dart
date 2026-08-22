import 'package:e_commerce/cubit/cart_cubit.dart';
import 'package:e_commerce/cubit/cart_states.dart';
import 'package:e_commerce/cubit/wishlist_cubit.dart';
import 'package:e_commerce/cubit/wishlist_states.dart';
import 'package:e_commerce/screens/cart_page.dart';
import 'package:e_commerce/screens/whishlist_page.dart';
import 'package:e_commerce/screens/home_page.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/app_logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

final List<Widget> pages = [
  HomePage(),
  WishlistPage(),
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
       return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (BuildContext context) {
            CartCubit cubit = CartCubit(CartLoading());
            cubit.loadCart();
            return cubit;
          },
        ),
        BlocProvider(
          create: (BuildContext context) {
            WishlistCubit cubit = WishlistCubit(WishlistLoading());
            cubit.loadWishlist();
            return cubit;
          },
        ),
      ],child: Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.deepPurple,
        title: AppLogo(fontSize: 33.5,),
        centerTitle: true,
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
        
      ),
      bottomNavigationBar: GNav(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        rippleColor: AppColors.grey, // tab button ripple color when pressed
        hoverColor:AppColors.grey, // tab button hover color
        haptic: true, // haptic feedback
        duration: Duration(milliseconds: 250), // tab animation duration
        gap: 8, // the tab button gap between icon and text
        color: AppColors.black, // unselected icon color
        activeColor: AppColors.white, // selected icon and text color
        tabBackgroundColor:AppColors.deepPurple, // selected tab background color
        iconSize: 31,
        padding: EdgeInsetsGeometry.all(23),
        selectedIndex: selectedIndex, 
        onTabChange: (index) {    
          //will handle with statemanagement instead     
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
            icon: Icons.shopping_cart_outlined,
            text: 'Cart',
                ),
                
        ],
      )),
    );
  }
}
