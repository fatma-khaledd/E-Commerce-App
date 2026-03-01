import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
//import 'package:e_commerce/assets/list_of_images.dart';

List<Widget> bags = [
  
Image.network("https://static.zara.net/assets/public/3186/397b/e16d433baf00/46eba9d0deef/16867410719-ult21/16867410719-ult21.jpg?ts=1734004052712&w=352&f=auto"),
Image.network('https://static.zara.net/assets/public/c42e/d955/436549bd812f/4591ab6ff9bb/16831610604-ult21/16831610604-ult21.jpg?ts=1756295699528&w=433'),
Image.network("https://static.zara.net/assets/public/d03a/e30a/795b477fa6d8/8da47ce47d27/16209710600-e1/16209710600-e1.jpg?ts=1766144252236&w=554&f=auto",),
Image.network('https://static.zara.net/assets/public/89a9/ed3a/b23948899738/ec90b737e4f4/16171710719-e2/16171710719-e2.jpg?ts=1770045141378'),
Image.network("https://static.zara.net/assets/public/f102/edb6/a73c484d8c8a/fb0f328252ce/16060610721-ult21/16060610721-ult21.jpg?ts=1757318161395&w={width}"),
Image.network("https://static.zara.net/assets/public/8069/8aa3/ad73495295eb/3a024f16f156/16211710700-ult21/16211710700-ult21.jpg?ts=1770378829901"),
Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrccQ23EGnqwd0RbOWLpnBA4N0ZT63F4KLf5BAVNruSQ&s",width: double.infinity,fit: BoxFit.cover,),
Image.network("https://static.zara.net/assets/public/12c6/75a3/9a5741d4b819/b500db97e382/16925610254-e1/16925610254-e1.jpg?ts=1764235334703",width: double.infinity,fit: BoxFit.cover,),
Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT-v2ib5QorGszUsBYqMSTUfGu_ZrPThHEbRA&s",width: double.infinity,fit: BoxFit.cover,),
Image.network("https://static.zara.net/assets/public/441e/c364/44f1449db4ba/a73b61a1db64/13520620800-e1/13520620800-e1.jpg?ts=1758790283274",width: double.infinity,fit: BoxFit.cover,),
Image.network('https://static.zara.net/assets/public/7dda/2ae1/8e58443899a4/b01f12d657f6/16085710111-f1/16085710111-f1.jpg?ts=1772010378143',width: double.infinity,fit: BoxFit.cover,),
Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSdpvewjCrusCU-ly9xWlmjPchshzugh_Yb1uQp54uNow&s',width: double.infinity,fit: BoxFit.cover,),
Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT6JS_VNr9fwftfavCOJe0R0Hz1MAfYHmxw9Q&s',width: double.infinity,fit: BoxFit.cover,),
Image.network('https://static.zara.net/assets/public/3044/4aea/115b47379c89/b28b92fcf69c/16125710111-e2/16125710111-e2.jpg?ts=1766417233622&w=528&f=auto',width: double.infinity,fit: BoxFit.cover,),
Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7-JT_HQSIJ1CQ24hOXmlvzsVl1QVTM0SW6Q&s',width: double.infinity,fit: BoxFit.cover,),
Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSbxSdCLnf0zehEBPRW5NP-nLNJ1a1XIsHt4BRqGBRYTQ&s',width: double.infinity,fit: BoxFit.cover,),
Image.network('https://static.zara.net/assets/public/9c3e/b33c/781d4c9dbf28/db7c56f3422b/16285710709-ult21/16285710709-ult21.jpg?ts=1771588312328&w=190&f=auto',width: double.infinity,fit: BoxFit.cover,),
Image.network('https://static.zara.net/assets/public/4cef/0b2c/de844a8d8068/9aa7ff2ea676/16464610624-e1/16464610624-e1.jpg?ts=1759395132504&w=433'),
Image.network('https://static.zara.net/assets/public/c7a6/9be4/2b6243baa148/eb0ead1b653b/16457610800-ult21/16457610800-ult21.jpg?ts=1759750706519&w=433'),
Image.network('https://static.zara.net/assets/public/9056/ef25/0cf14e03b471/10080ee26015/16392610624-ult21/16392610624-ult21.jpg?ts=1754488151956&w=433'),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor:Colors.deepPurple ,
        title: Text('ZaHra',
        style:TextStyle(
        fontFamily: 'Castellar',
        fontSize: 33.5,
        fontWeight: FontWeight.bold,
        fontStyle: FontStyle.italic,
        color: Colors.white))),
        body: Container(
         padding: EdgeInsets.all(20),
         child:
            ListView.builder(
              itemCount: bags.length,
              itemBuilder: (context, i) {
                return Container(child:bags[i]);
              },
            ),
          
        
         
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
      tabBackgroundColor:Colors.deepPurple, // selected tab background color
      iconSize: 31,
      padding: EdgeInsetsGeometry.all(22), 
      tabs: [
        GButton(icon: Icons.home, text: 'Home',),
        GButton(icon: Icons.favorite_border_sharp, text: 'Wishlist'),
        GButton(icon: Icons.person, text: 'Profile'),
        GButton(icon: Icons.shopping_cart_outlined, text: 'Cart'),
      ],
      ),
      
    );
  }
}
