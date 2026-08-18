// import 'package:http/http.dart' as http;
// import 'dart:convert';

// void main() async {
//   const String baseUrl =
//       'https://69da76b226585bd92dd3e812.mockapi.io/api/products';

//   final products = [
//     // Bags
//     {
//       "title": "Classic Black Bag",
//       "price": 350,
//       "description": "Elegant classic black handbag",
//       "thumbnail": "https://i.pinimg.com/736x/ec/e7/8d/ece78db148df8fb311ece94bda199aed.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Boozora Shoulder Bag",
//       "price": 380,
//       "description": "Chic shoulder bag from Boozora",
//       "thumbnail": "https://boozora.com/cdn/shop/products/SKU-03_1fc32f61-e052-4aee-a844-4066ce047941.jpg?v=1686751152",
//       "category": "Bags"
//     },
//     {
//       "title": "Pink Handbag",
//       "price": 450,
//       "description": "Cute pink handbag",
//       "thumbnail": "https://i.pinimg.com/736x/6f/06/47/6f064734dc97588f349c8cf11ccc9c75.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Brown Leather Bag",
//       "price": 299,
//       "description": "Classic brown leather bag",
//       "thumbnail": "https://i.pinimg.com/736x/9f/c8/ad/9fc8ad727b73e472d473091915831cfa.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Luxury Tote Bag",
//       "price": 599,
//       "description": "Premium luxury tote bag",
//       "thumbnail": "https://i.pinimg.com/1200x/0f/00/79/0f007919189d9aa9f875400dff1a2498.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Beige Handbag",
//       "price": 420,
//       "description": "Elegant beige handbag",
//       "thumbnail": "https://i.pinimg.com/736x/a0/e5/c5/a0e5c56bc2bff3ce51280beced1a6cd3.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Designer Bag",
//       "price": 750,
//       "description": "Stunning designer bag",
//       "thumbnail": "https://i.pinimg.com/1200x/34/89/32/348932ee2a7393c193aa70378ae33736.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "White Handbag",
//       "price": 380,
//       "description": "Clean white handbag",
//       "thumbnail": "https://i.pinimg.com/1200x/e4/4e/d0/e44ed0087a96618bd84f5aedb45205de.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Mini Crossbody Bag",
//       "price": 260,
//       "description": "Cute mini crossbody bag",
//       "thumbnail": "https://i.pinimg.com/736x/c3/02/94/c302943385d67c3751636334d72e1f62.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Structured Handbag",
//       "price": 490,
//       "description": "Classic structured handbag",
//       "thumbnail": "https://i.pinimg.com/1200x/56/ea/51/56ea511a12f4f4ceffaf1800e4525886.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Chain Bag",
//       "price": 520,
//       "description": "Chic chain bag",
//       "thumbnail": "https://i.pinimg.com/1200x/7e/74/e7/7e74e7f35ae3e731d0c20a09a1311073.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Bag 1",
//       "price": 350,
//       "description": "Elegant handbag",
//       "thumbnail": "https://i.pinimg.com/736x/7e/9c/fb/7e9cfb0cc3da315a3c518c763b546dd7.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Bag 2",
//       "price": 320,
//       "description": "Stylish handbag",
//       "thumbnail": "https://i.pinimg.com/736x/6a/23/9f/6a239feeec71778222a6fc9c7a77f888.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Magchic Bag 1",
//       "price": 400,
//       "description": "Trendy bag from Magchic",
//       "thumbnail": "https://magchic.com/cdn/shop/products/2_da89702a-b1fd-4c5c-8ad7-b9b54028a695.jpg?v=1663734299",
//       "category": "Bags"
//     },
//     {
//       "title": "Clioce Bag",
//       "price": 450,
//       "description": "Premium bag from Clioce",
//       "thumbnail": "https://clioce.com/cdn/shop/files/2_6cbaf675-bf74-4e16-a611-b9853e3da373.jpg?v=1736889203",
//       "category": "Bags"
//     },
//     {
//       "title": "Bag 3",
//       "price": 299,
//       "description": "Classic handbag",
//       "thumbnail": "https://i.pinimg.com/736x/25/af/11/25af1124af0a753d8a5bc9409d6520aa.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Magchic Bag 2",
//       "price": 380,
//       "description": "Chic bag from Magchic",
//       "thumbnail": "https://magchic.com/cdn/shop/products/1_d30423b2-ec7a-4e20-8bb0-16f412400ab9.jpg?v=1663728003",
//       "category": "Bags"
//     },
//     {
//       "title": "Conean Bag 1",
//       "price": 420,
//       "description": "Elegant bag from Conean",
//       "thumbnail": "https://conean.com/cdn/shop/files/3_77b23a26-de43-4d88-a20f-cdb5b1108c38.jpg?v=1750334499",
//       "category": "Bags"
//     },
//     {
//       "title": "Conean Bag 2",
//       "price": 390,
//       "description": "Stylish bag from Conean",
//       "thumbnail": "https://conean.com/cdn/shop/files/30_ad522916-c3d8-4641-a9c5-7720d8ab76d9.png?v=1750334499",
//       "category": "Bags"
//     },
//     {
//       "title": "Boozora Classic Bag",
//       "price": 360,
//       "description": "Classic bag from Boozora",
//       "thumbnail": "https://boozora.com/cdn/shop/products/1648094187bbbec374f7f2b954d9e5c7b33ab4266a_thumbnail_750x_19323c85-36a2-42a1-8211-c832cfb0d4a5.jpg?v=1686744067",
//       "category": "Bags"
//     },
//     {
//       "title": "Magchic Bag 3",
//       "price": 410,
//       "description": "Premium bag from Magchic",
//       "thumbnail": "https://magchic.com/cdn/shop/products/2_e2ff8cc8-bc33-4156-80cd-d73b251f8b0c.jpg?v=1663742611",
//       "category": "Bags"
//     },
//     {
//       "title": "Magchic Bag 4",
//       "price": 370,
//       "description": "Trendy bag from Magchic",
//       "thumbnail": "https://magchic.com/cdn/shop/products/1_7e83f6c2-3081-4b3a-b2d6-1fb12f449657.jpg?v=1663742611",
//       "category": "Bags"
//     },
//     {
//       "title": "Bag 4",
//       "price": 550,
//       "description": "Luxury handbag",
//       "thumbnail": "https://i.pinimg.com/1200x/68/9a/75/689a752061c98dad72d4fa20aaf9ef05.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Magchic Bag 5",
//       "price": 430,
//       "description": "Elegant bag from Magchic",
//       "thumbnail": "https://magchic.com/cdn/shop/products/3_ca1a4ec8-9f47-49c3-b902-3db898118ae9.jpg?v=1663739166",
//       "category": "Bags"
//     },
//     {
//       "title": "Magchic Bag 6",
//       "price": 340,
//       "description": "Chic bag from Magchic",
//       "thumbnail": "https://magchic.com/cdn/shop/products/1_cc141750-189f-403e-817d-a6b4976aa82d.jpg?v=1663742529",
//       "category": "Bags"
//     },
//     {
//       "title": "Rae Jeans Bag 1",
//       "price": 280,
//       "description": "Stylish bag from Rae Jeans",
//       "thumbnail": "https://raejeans.com/cdn/shop/products/product-image-1498578582.jpg?v=1692206575",
//       "category": "Bags"
//     },
//     {
//       "title": "Rae Jeans Bag 2",
//       "price": 310,
//       "description": "Trendy bag from Rae Jeans",
//       "thumbnail": "https://raejeans.com/cdn/shop/products/2022-11-10_1.54.38AM.png?v=1692206575",
//       "category": "Bags"
//     },
//     {
//       "title": "Bag 5",
//       "price": 600,
//       "description": "Designer handbag",
//       "thumbnail": "https://i.pinimg.com/1200x/8b/75/01/8b75011b5fc443688fc81314207d908b.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Bag 6",
//       "price": 330,
//       "description": "Classic handbag",
//       "thumbnail": "https://i.pinimg.com/736x/4a/a2/e9/4aa2e9d2418fbc061a0e0ca788e5e37a.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Bag 7",
//       "price": 290,
//       "description": "Elegant handbag",
//       "thumbnail": "https://i.pinimg.com/736x/31/73/39/31733933c1c25f23158b982736679354.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Bag 8",
//       "price": 480,
//       "description": "Luxury handbag",
//       "thumbnail": "https://i.pinimg.com/1200x/07/c3/48/07c348fc15e96ae4a582fc102fe7de74.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Bag 9",
//       "price": 520,
//       "description": "Premium handbag",
//       "thumbnail": "https://i.pinimg.com/1200x/99/3a/9a/993a9af85b2f4518809db16270fc99c0.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Bag 10",
//       "price": 460,
//       "description": "Stylish handbag",
//       "thumbnail": "https://i.pinimg.com/1200x/49/37/05/493705d1fb7d9e1adbfe1c6de8ef39c3.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Conean Bag 3",
//       "price": 395,
//       "description": "Trendy bag from Conean",
//       "thumbnail": "https://conean.com/cdn/shop/files/1_0aea0fe6-3236-481b-a6ad-e4d8c7d74a3d.jpg?v=1750331311",
//       "category": "Bags"
//     },
//     {
//       "title": "Bag 11",
//       "price": 440,
//       "description": "Chic handbag",
//       "thumbnail": "https://i.pinimg.com/1200x/9a/6a/7f/9a6a7febb9e601cea3fd10b09b0422d1.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Ekooy Bag",
//       "price": 375,
//       "description": "Elegant bag from Ekooy",
//       "thumbnail": "https://ekooy.com/cdn/shop/files/2_c8451282-176f-4a05-83c9-c00ba8705262.jpg?v=1752917771",
//       "category": "Bags"
//     },
//     {
//       "title": "Bag 12",
//       "price": 315,
//       "description": "Classic handbag",
//       "thumbnail": "https://i.pinimg.com/736x/dd/07/44/dd0744c365c7c743c159fdb2573a95d8.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Bag 13",
//       "price": 355,
//       "description": "Stylish handbag",
//       "thumbnail": "https://i.pinimg.com/736x/0c/bb/f3/0cbbf3ff05969ae67c6d4d70715e702b.jpg",
//       "category": "Bags"
//     },
//     {
//       "title": "Zzkit Baguette Bag",
//       "price": 410,
//       "description": "Vintage soft PU leather baguette bag",
//       "thumbnail": "https://zzkit.com/cdn/shop/files/itgirl-shop-vintage-soft-pu-leather-shouler-baguette-bag-27998707023907.jpg?v=1713425380",
//       "category": "Bags"
//     },
//     {
//       "title": "Zara Blue Structured Bag",
//       "price": 350,
//       "description": "Classic blue structured handbag from Zara",
//       "thumbnail": "https://static.zara.net/assets/public/3186/397b/e16d433baf00/46eba9d0deef/16867410719-ult21/16867410719-ult21.jpg?ts=1734004052712&w=352&f=auto",
//       "category": "Bags"
//     },
//     {
//       "title": "Zara Brown Leather Bag",
//       "price": 400,
//       "description": "Elegant brown leather handbag from Zara",
//       "thumbnail": "https://static.zara.net/assets/public/c42e/d955/436549bd812f/4591ab6ff9bb/16831610604-ult21/16831610604-ult21.jpg?ts=1756295699528&w=433",
//       "category": "Bags"
//     },
//     {
//       "title": "Zara Mini Crossbody Bag",
//       "price": 299,
//       "description": "Trendy mini crossbody bag from Zara",
//       "thumbnail": "https://static.zara.net/assets/public/d03a/e30a/795b477fa6d8/8da47ce47d27/16209710600-e1/16209710600-e1.jpg?ts=1766144252236&w=554&f=auto",
//       "category": "Bags"
//     },
//     {
//       "title": "Zara Tote Bag",
//       "price": 320,
//       "description": "Spacious tote bag from Zara",
//       "thumbnail": "https://static.zara.net/assets/public/89a9/ed3a/b23948899738/ec90b737e4f4/16171710719-e2/16171710719-e2.jpg?ts=1770045141378",
//       "category": "Bags"
//     },
//     {
//       "title": "Zara Shoulder Bag",
//       "price": 380,
//       "description": "Stylish shoulder bag from Zara",
//       "thumbnail": "https://static.zara.net/assets/public/f102/edb6/a73c484d8c8a/fb0f328252ce/16060610721-ult21/16060610721-ult21.jpg?ts=1757318161395&w=352",
//       "category": "Bags"
//     },
//     {
//       "title": "Zara Quilted Bag",
//       "price": 450,
//       "description": "Elegant quilted bag from Zara",
//       "thumbnail": "https://static.zara.net/assets/public/8069/8aa3/ad73495295eb/3a024f16f156/16211710700-ult21/16211710700-ult21.jpg?ts=1770378829901",
//       "category": "Bags"
//     },
//     {
//       "title": "Zara Bucket Bag",
//       "price": 360,
//       "description": "Trendy bucket bag from Zara",
//       "thumbnail": "https://static.zara.net/assets/public/12c6/75a3/9a5741d4b819/b500db97e382/16925610254-e1/16925610254-e1.jpg?ts=1764235334703",
//       "category": "Bags"
//     },
//     {
//       "title": "Zara Chain Bag",
//       "price": 420,
//       "description": "Chic chain bag from Zara",
//       "thumbnail": "https://static.zara.net/assets/public/441e/c364/44f1449db4ba/a73b61a1db64/13520620800-e1/13520620800-e1.jpg?ts=1758790283274",
//       "category": "Bags"
//     },
//     {
//       "title": "Zara Mini Bag",
//       "price": 280,
//       "description": "Cute mini bag from Zara",
//       "thumbnail": "https://static.zara.net/assets/public/7dda/2ae1/8e58443899a4/b01f12d657f6/16085710111-f1/16085710111-f1.jpg?ts=1772010378143",
//       "category": "Bags"
//     },
//     {
//       "title": "Zara Black Bag",
//       "price": 390,
//       "description": "Classic black bag from Zara",
//       "thumbnail": "https://static.zara.net/assets/public/3044/4aea/115b47379c89/b28b92fcf69c/16125710111-e2/16125710111-e2.jpg?ts=1766417233622&w=528&f=auto",
//       "category": "Bags"
//     },
//     {
//       "title": "Zara Structured Bag",
//       "price": 410,
//       "description": "Elegant structured bag from Zara",
//       "thumbnail": "https://static.zara.net/assets/public/9c3e/b33c/781d4c9dbf28/db7c56f3422b/16285710709-ult21/16285710709-ult21.jpg?ts=1771588312328&w=190&f=auto",
//       "category": "Bags"
//     },
//     {
//       "title": "Zara Crossbody",
//       "price": 310,
//       "description": "Stylish crossbody bag from Zara",
//       "thumbnail": "https://static.zara.net/assets/public/4cef/0b2c/de844a8d8068/9aa7ff2ea676/16464610624-e1/16464610624-e1.jpg?ts=1759395132504&w=433",
//       "category": "Bags"
//     },
//     {
//       "title": "Zara Leather Bag",
//       "price": 480,
//       "description": "Premium leather bag from Zara",
//       "thumbnail": "https://static.zara.net/assets/public/c7a6/9be4/2b6243baa148/eb0ead1b653b/16457610800-ult21/16457610800-ult21.jpg?ts=1759750706519&w=433",
//       "category": "Bags"
//     },
//     {
//       "title": "Zara Handle Bag",
//       "price": 340,
//       "description": "Chic handle bag from Zara",
//       "thumbnail": "https://static.zara.net/assets/public/9056/ef25/0cf14e03b471/10080ee26015/16392610624-ult21/16392610624-ult21.jpg?ts=1754488151956&w=433",
//       "category": "Bags"
//     },

//     // Hoodies
//     {
//       "title": "Hoodie 1",
//       "price": 250,
//       "description": "Stylish hoodie",
//       "thumbnail": "https://i.pinimg.com/1200x/9f/a4/0a/9fa40a69a05b7a3b168d1430f2f6896c.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 2",
//       "price": 220,
//       "description": "Cozy hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/b3/ad/31/b3ad31e353aa997d2b6046318cc08cec.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 3",
//       "price": 200,
//       "description": "Trendy hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/cd/9c/25/cd9c256c583f950c9afeede3075e99a2.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 4",
//       "price": 230,
//       "description": "Classic hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/bd/bd/79/bdbd79fc3c24483bfdd2203c2d6235fc.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Cartoon Printed Hoodie 1",
//       "price": 260,
//       "description": "Hip hop loose sweatshirt oversized",
//       "thumbnail": "https://shop.princessace.com/cdn/shop/files/Cartoon-Boy-Brainstorming-Printed-Hoodies-Mens-Hip-Hop-Loose-Sweatshirt-Oversized-Fashion-Clothes-Fleece-Pullover-Sweatshirts-60cc468a-bead-45f8-91c8-3d720c727f99.webp?v=1760749668",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Cartoon Printed Hoodie 2",
//       "price": 260,
//       "description": "Hip hop loose sweatshirt oversized",
//       "thumbnail": "https://shop.princessace.com/cdn/shop/files/Cartoon-Boy-Brainstorming-Printed-Hoodies-Mens-Hip-Hop-Loose-Sweatshirt-Oversized-Fashion-Clothes-Fleece-Pullover-Sweatshirts.jpg?v=1760749668",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 5",
//       "price": 210,
//       "description": "Elegant hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/c4/bd/f2/c4bdf236810707b06c605e3c38aedf93.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 6",
//       "price": 240,
//       "description": "Premium hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/71/66/09/716609ae6cfa020b40263778b4cb5687.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 7",
//       "price": 220,
//       "description": "Comfortable hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/7a/54/da/7a54dae594392abe09e3a5bc390012a7.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 8",
//       "price": 190,
//       "description": "Casual hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/f7/9d/9b/f79d9b157b5bbf53f94f6bc0e70845d8.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 9",
//       "price": 280,
//       "description": "Luxury hoodie",
//       "thumbnail": "https://i.pinimg.com/1200x/06/52/61/065261b0ff656a454b9fe86c2e12e34e.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 10",
//       "price": 215,
//       "description": "Stylish hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/6f/b3/26/6fb326dcb4d7deac619292becd3bd3fc.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 11",
//       "price": 235,
//       "description": "Cozy hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/ba/20/ce/ba20ce0aa86a3bbfe6dd64084e8affdc.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 12",
//       "price": 200,
//       "description": "Trendy hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/7e/80/35/7e8035843e7abe3aacddd634d5e46733.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 13",
//       "price": 245,
//       "description": "Classic hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/8c/ca/9d/8cca9dfb7d1dd2a8f21044e533925c10.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 14",
//       "price": 255,
//       "description": "Premium hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/c6/bc/d8/c6bcd8e5a08b2109fc32f3f31593e6ee.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 15",
//       "price": 225,
//       "description": "Elegant hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/73/4e/f8/734ef8c79e37754bc054c38b8b1f91d4.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 16",
//       "price": 195,
//       "description": "Casual hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/fe/b2/11/feb211abaaa60ada88f6aaac9959c951.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Purple Dragon Hoodie",
//       "price": 299,
//       "description": "Unique purple dragon hoodie",
//       "thumbnail": "https://weareabsolute.shop/cdn/shop/files/purpledragonhoodie-pngfront.png?v=1772891565&width=832",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 17",
//       "price": 210,
//       "description": "Stylish hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/74/a2/7d/74a27decd589f22dc2450a1e30988c38.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 18",
//       "price": 230,
//       "description": "Cozy hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/16/69/ad/1669ad6db67abf24d6265ac4881494dc.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 19",
//       "price": 220,
//       "description": "Trendy hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/a5/41/1d/a5411dfea8ba64769a2e34e8852b2222.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 20",
//       "price": 240,
//       "description": "Classic hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/5b/41/a8/5b41a8410b93801b912d6decf55f4a42.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 21",
//       "price": 250,
//       "description": "Premium hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/cc/f1/77/ccf177041a6a368d43c0cf9401c48af1.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 22",
//       "price": 205,
//       "description": "Elegant hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/5f/89/8d/5f898dae232076de4f884e9064e8caca.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 23",
//       "price": 275,
//       "description": "Luxury hoodie",
//       "thumbnail": "https://i.pinimg.com/1200x/68/02/4e/68024e162ef7f7b538fcf666566c8f8f.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 24",
//       "price": 215,
//       "description": "Casual hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/65/36/7f/65367ff5fbbc5780847a73633b12c807.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 25",
//       "price": 235,
//       "description": "Stylish hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/eb/b6/d0/ebb6d03748f7ed24cdf517cad6ad6ef4.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Darwin School Hoodie",
//       "price": 260,
//       "description": "Blue beige darwin school cotton long sleeve hoodie",
//       "thumbnail": "https://zzkit.com/cdn/shop/files/itgirl-shop-blue-beige-darwin-school-cotton-long-sleeve-hoodie-free-size-blue-3827044843555.jpg?v=1713439804",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 26",
//       "price": 290,
//       "description": "Premium hoodie",
//       "thumbnail": "https://i.pinimg.com/1200x/f9/1f/bb/f91fbb9c10ddefce56a6f64c63e77309.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 27",
//       "price": 200,
//       "description": "Cozy hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/9d/2b/48/9d2b48b03d1ebbf905635739227cee54.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 28",
//       "price": 220,
//       "description": "Trendy hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/88/e4/fa/88e4fa9f597da072d25180021e91d03c.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 29",
//       "price": 245,
//       "description": "Classic hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/b6/fe/0b/b6fe0b52fadbaadd499194525ac524a8.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 30",
//       "price": 270,
//       "description": "Luxury hoodie",
//       "thumbnail": "https://i.pinimg.com/1200x/18/59/f7/1859f7b9f66f774becc490e4c9f57aae.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 31",
//       "price": 210,
//       "description": "Stylish hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/6d/e6/43/6de6439680b01788bff921ab8c0efffe.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 32",
//       "price": 285,
//       "description": "Premium hoodie",
//       "thumbnail": "https://i.pinimg.com/1200x/5d/4c/c7/5d4cc7374da9ed0ff4571a8cee31c947.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 33",
//       "price": 195,
//       "description": "Casual hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/25/96/6a/25966acfedd89e9747b8341c4c3bc4c0.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 34",
//       "price": 215,
//       "description": "Elegant hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/00/5e/8d/005e8dde47b9022308d1a24f1eceda83.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 35",
//       "price": 235,
//       "description": "Cozy hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/1a/fe/35/1afe3585a361f947365237d61027f22f.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 36",
//       "price": 265,
//       "description": "Trendy hoodie",
//       "thumbnail": "https://i.pinimg.com/1200x/10/bf/ac/10bfac60fc4c85d1f67afe7d68f6461f.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 37",
//       "price": 225,
//       "description": "Classic hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/7e/d5/2e/7ed52e9d9720fe67594983b2fa2859f0.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 38",
//       "price": 245,
//       "description": "Stylish hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/47/78/0f/47780fa3479987907fcdfec0f7730094.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 39",
//       "price": 255,
//       "description": "Premium hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/bd/df/fd/bddffd37e8e5e58f0b5957fb01000a42.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Kroyy Hoodie 1",
//       "price": 280,
//       "description": "Trendy hoodie from Kroyy",
//       "thumbnail": "https://kroyy.com/cdn/shop/files/S74e7aacb5c3048498cfa19a7904ce85ec.webp?v=1727074510",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 40",
//       "price": 200,
//       "description": "Cozy hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/1a/bb/63/1abb63cb5fec86f33b2de4fc4066c948.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 41",
//       "price": 275,
//       "description": "Luxury hoodie",
//       "thumbnail": "https://i.pinimg.com/1200x/4c/50/2f/4c502fd7737a8068db1f2a2ca0e10196.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 42",
//       "price": 220,
//       "description": "Casual hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/6d/ad/66/6dad6622316ef0ef67f69335565cbce8.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 43",
//       "price": 240,
//       "description": "Elegant hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/86/26/58/8626589c032f0e7b0ea6988bdae71ca9.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 44",
//       "price": 210,
//       "description": "Stylish hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/f8/de/a7/f8dea731c063f98cf044e9d6a62734fb.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 45",
//       "price": 230,
//       "description": "Trendy hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/3f/02/ca/3f02ca1e1e7f60a8747ea8f2185925a1.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 46",
//       "price": 250,
//       "description": "Classic hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/5a/14/03/5a140355086a56f0b89dbd8236fc2e0a.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 47",
//       "price": 285,
//       "description": "Premium hoodie",
//       "thumbnail": "https://i.pinimg.com/1200x/89/41/f6/8941f671a3d216820bdef28b24109c3b.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 48",
//       "price": 195,
//       "description": "Cozy hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/0e/2a/ed/0e2aedf0621f345edaa5a944478dc8fb.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 49",
//       "price": 215,
//       "description": "Casual hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/90/3f/88/903f880353b662b1c1cc3440c5c1925f.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 50",
//       "price": 235,
//       "description": "Elegant hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/1c/00/07/1c0007ce68a2374a00262cf3a36f02f5.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 51",
//       "price": 260,
//       "description": "Stylish hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/2f/cd/60/2fcd604074ad48ffaf90c6b76a388f12.jpg",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Kroyy Hoodie 2",
//       "price": 290,
//       "description": "Premium hoodie from Kroyy",
//       "thumbnail": "https://kroyy.com/cdn/shop/files/H3e50259156d74ff98250ddb85d2d7a6ao.jpg?v=1727076522",
//       "category": "Hoodies"
//     },
//     {
//       "title": "Hoodie 52",
//       "price": 220,
//       "description": "Trendy hoodie",
//       "thumbnail": "https://i.pinimg.com/736x/0a/da/78/0ada78e9efbb355eef0a1072897045df.jpg",
//       "category": "Hoodies"
//     },

//     // Shoes
//     {
//       "title": "Shoe 1",
//       "price": 320,
//       "description": "Stylish women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/5d/7b/30/5d7b30bce3e40f26bdc0709ab1ae55cd.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 2",
//       "price": 280,
//       "description": "Elegant women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/e6/d1/3a/e6d13a0425295b2ade7da54450a348e5.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 3",
//       "price": 350,
//       "description": "Trendy women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/97/e0/f5/97e0f5990b9e8e038febfe078a302568.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 4",
//       "price": 299,
//       "description": "Classic women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/3b/25/02/3b2502ea90750bb64fd3ccadf9850bdb.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 5",
//       "price": 310,
//       "description": "Comfortable women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/4c/6f/76/4c6f76a2db4106b2a0dad55798c334cc.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 6",
//       "price": 270,
//       "description": "Casual women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/32/7c/05/327c0516f0897e0df1fff29b9eb604c0.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 7",
//       "price": 330,
//       "description": "Premium women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/29/11/65/29116500971ad4556ac7b75fcc2b2da7.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 8",
//       "price": 290,
//       "description": "Chic women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/44/09/7b/44097bed6e8216a69d6d9cd0e06f71d8.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 9",
//       "price": 380,
//       "description": "Luxury women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/1b/c5/90/1bc5903f3a0269a390e4ca64ad7653ee.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 10",
//       "price": 260,
//       "description": "Elegant women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/6b/8e/64/6b8e6416f5cf91aca90088e9ad8d8db6.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 11",
//       "price": 300,
//       "description": "Breathable PU mesh flat shoe",
//       "thumbnail": "https://img.fantaskycdn.com/588f1a1df943c71dca79a78cb4efe958_750x.jpeg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 12",
//       "price": 275,
//       "description": "Stylish women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/f6/3a/0d/f63a0d1fa723ce10a9aedd6704920538.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 13",
//       "price": 320,
//       "description": "Platform sneaker shoe",
//       "thumbnail": "https://vreeo.com/cdn/shop/files/Woman-Spring-autumn-Comfortable-Breathable-PU-Mesh-Flats-Female-Platform-Sneakers-Women-Chaussure-Casual-Shoes-Drop_1500x1500_EMBED_1_d0d57051-62a3-48ac-8dda-b8c1bb6d520a.png?v=1713370932",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 14",
//       "price": 285,
//       "description": "Classic women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/60/31/51/60315169bd25fdd4552d9dbf397a6d37.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 15",
//       "price": 340,
//       "description": "Trendy women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/cd/a0/f9/cda0f9e748b0561f858283d968b9c42b.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 16",
//       "price": 265,
//       "description": "Casual women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/11/64/03/116403900f2a52e96181a0831176aae5.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 17",
//       "price": 295,
//       "description": "Elegant women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/6d/18/77/6d18777879496b696224e5421c721fed.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 18",
//       "price": 310,
//       "description": "Premium women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/76/9d/62/769d629fa24fec4c9fb4e6315852e560.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 19",
//       "price": 350,
//       "description": "Stylish women's shoe",
//       "thumbnail": "https://kroyy.com/cdn/shop/files/Sc570de2bf21a4cdf8fe8a8f05ceb10bf0.webp?v=1727074304",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 20",
//       "price": 330,
//       "description": "Chic women's shoe",
//       "thumbnail": "https://kroyy.com/cdn/shop/files/S92c9fec037c94bdd8fcc4cf99af4af89W.webp?v=1727074304",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 21",
//       "price": 390,
//       "description": "Luxury women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/cd/0c/e3/cd0ce3f5aa4718a2ed7eb674fb17a79f.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 22",
//       "price": 370,
//       "description": "Classic women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/0d/22/dd/0d22dd6d1506e0a03adc2cd79d6de8e6.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 23",
//       "price": 345,
//       "description": "Elegant women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/0d/c4/80/0dc480af22183774a4c8aeca09f36fba.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 24",
//       "price": 360,
//       "description": "Comfortable platform wedge sneaker",
//       "thumbnail": "https://leemom.com/cdn/shop/files/Comfortable-Platform-Women-s-Wedge-Sneaker-All-For-Me-Today-3435_fd768e3b-56dc-482e-89de-f10d07baab37_1000x.jpg?v=1763349143",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 25",
//       "price": 280,
//       "description": "Stylish flat shoe",
//       "thumbnail": "https://img.fantaskycdn.com/34cf7e05166b79c915acb18e7c9301e1_750x.jpeg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 26",
//       "price": 400,
//       "description": "Premium women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/ee/0a/00/ee0a00c35dabe8d030b8ed199357f493.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 27",
//       "price": 420,
//       "description": "Luxury women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/fe/b2/18/feb218faa765386cbcb69a61761493a3.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 28",
//       "price": 290,
//       "description": "Trendy women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/f4/8b/08/f48b089a371e8977d77f339db3af9e56.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 29",
//       "price": 275,
//       "description": "Classic women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/a0/24/00/a0240094b513ceadeae27df2deb18a57.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 30",
//       "price": 315,
//       "description": "Elegant women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/03/15/f3/0315f36da3fed00a1be5a86e1b0f2378.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 31",
//       "price": 260,
//       "description": "Casual women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/11/44/37/11443751f9349ab25947012968f404dd.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 32",
//       "price": 335,
//       "description": "Stylish women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/e5/46/9f/e5469fb6520ee5a99b94d35787d40fa3.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 33",
//       "price": 380,
//       "description": "Premium women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/78/91/61/789161fb68462159b073a13e1fbc6cbc.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 34",
//       "price": 395,
//       "description": "Luxury women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/1b/0b/ae/1b0bae0030614a25eafd09d49fe115c8.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 35",
//       "price": 270,
//       "description": "Chic women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/47/8a/ca/478acae0f2aa4ec6219f750f99b9311e.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 36",
//       "price": 410,
//       "description": "Elegant women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/d9/1e/f7/d91ef7df9c4452f3a85530b21e9d2d19.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 37",
//       "price": 295,
//       "description": "Trendy women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/7e/e2/de/7ee2de497cf095a5f47017316ecc68f3.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 38",
//       "price": 430,
//       "description": "Premium women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/07/c9/bf/07c9bf94e8e69b305ba55fa898d47777.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 39",
//       "price": 375,
//       "description": "Classic women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/37/f3/4c/37f34c5fe694dd212dfacc5eb251ec20.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 40",
//       "price": 355,
//       "description": "Stylish women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/37/58/fc/3758fcfb5ba5aa72ab9b07069a35e81b.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 41",
//       "price": 285,
//       "description": "Casual women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/de/63/de/de63de6f1ecc9b7828b79c2622aec25a.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 42",
//       "price": 300,
//       "description": "Elegant women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/f0/65/99/f065994069c7692f04030eb4fe5dd406.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 43",
//       "price": 265,
//       "description": "Comfortable women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/c8/d7/33/c8d73313be3761cd5ad44990ae154a23.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 44",
//       "price": 320,
//       "description": "Chic women's shoe",
//       "thumbnail": "https://magchic.com/cdn/shop/files/O1CN01hB6RTk2GrCLFaVXDO__2206367249068-0-cib.jpg?v=1746549214",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 45",
//       "price": 290,
//       "description": "Trendy women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/f2/84/b5/f284b50a1aa996b0cb4cfd01f4e5f392.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 46",
//       "price": 365,
//       "description": "Premium women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/5f/32/aa/5f32aa87a9f3c1cdc26024707b90d1be.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 47",
//       "price": 280,
//       "description": "Stylish women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/86/25/7e/86257ee065118704124541d0e6a35319.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 48",
//       "price": 400,
//       "description": "Luxury women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/b2/3c/e8/b23ce8ade135a59b771cd893ee6e1c76.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 49",
//       "price": 310,
//       "description": "Classic women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/fd/68/d3/fd68d34ac8f9183c79e318de383fea67.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 50",
//       "price": 295,
//       "description": "Retro casual board shoe",
//       "thumbnail": "https://loczu.com/cdn/shop/files/retro-casual-board-shoes-outfit-ideas_1000x.jpg?v=1772611991",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 51",
//       "price": 420,
//       "description": "Premium women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/fc/f3/5f/fcf35f0ffe0b5d56c4a3241dde19eeab.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 52",
//       "price": 275,
//       "description": "Elegant women's shoe",
//       "thumbnail": "https://magchic.com/cdn/shop/files/21116069957_831426857.jpg?v=1746549167",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 53",
//       "price": 385,
//       "description": "Luxury women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/a1/72/d2/a172d2ef328321c7c647fe7f1b01226f.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 54",
//       "price": 360,
//       "description": "Stylish women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/7a/44/c3/7a44c3b3477746f1d7866f840e37dbbd.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 55",
//       "price": 305,
//       "description": "Trendy women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/f6/89/a1/f689a1989e423567b49917df253c1c52.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 56",
//       "price": 270,
//       "description": "Casual women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/8c/42/9c/8c429cd272fce4ca3036a87c713fdb24.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 57",
//       "price": 315,
//       "description": "Elegant women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/3d/42/74/3d4274a946093a635bef178956be7141.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 58",
//       "price": 440,
//       "description": "Premium women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/dc/f5/57/dcf55779e8ef3ab619498b7413e3399d.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 59",
//       "price": 285,
//       "description": "Classic women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/cb/fb/97/cbfb974e2f604336527c745eef2e3784.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 60",
//       "price": 395,
//       "description": "Luxury women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/78/5f/57/785f57c83fb8908f9dc7b81e7bee64a6.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 61",
//       "price": 260,
//       "description": "Stylish women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/a6/11/15/a611150261c30d6bcf4efb25bb2f9d89.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 62",
//       "price": 450,
//       "description": "Premium women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/ef/a2/56/efa2562ee456ddfe3895fe095f68e764.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 63",
//       "price": 415,
//       "description": "Elegant women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/fe/3c/6d/fe3c6d50bf76effece3ef3ed6fa9cd65.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 64",
//       "price": 280,
//       "description": "Casual women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/6d/ca/c3/6dcac3971630fcde3bfb94c1d65b4e68.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 65",
//       "price": 300,
//       "description": "Trendy women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/31/1e/d1/311ed14a65323754ca0f9e37940cfadb.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 66",
//       "price": 325,
//       "description": "Chic women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/69/da/f9/69daf91578b902f787bde5a6cb6066ee.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 67",
//       "price": 460,
//       "description": "Luxury women's shoe",
//       "thumbnail": "https://i.pinimg.com/1200x/b0/cd/5c/b0cd5c6509f9f476490950096f85205d.jpg",
//       "category": "Shoes"
//     },
//     {
//       "title": "Shoe 68",
//       "price": 290,
//       "description": "Classic women's shoe",
//       "thumbnail": "https://i.pinimg.com/736x/31/c9/5e/31c95e4bd1cb2304d2684714be7b3683.jpg",
//       "category": "Shoes"
//     },
//   ];

//   // امسحي المنتجات القديمة
//   print('بنمسح المنتجات القديمة...');
//   for (int i = 1; i <= 200; i++) {
//     await http.delete(Uri.parse('$baseUrl/$i'));
//   }
//   print('تم المسح ✅');

//   // ضيفي المنتجات الجديدة
//   print('بنضيف المنتجات الجديدة...');
//   for (var product in products) {
//     final response = await http.post(
//       Uri.parse(baseUrl),
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode(product),
//     );
//     if (response.statusCode == 201) {
//       print('تم إضافة ${product["title"]} ✅');
//     } else {
//       print('فشل إضافة ${product["title"]} ❌');
//     }
//   }

//   print('خلص! 🎉');
// }