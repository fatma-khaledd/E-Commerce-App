import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import '../services/cart_service.dart';
import '../data/product_data.dart';
import '../services/api_service.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<String> cartIds = [];
  List<Product> cartProducts = [];

  @override
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    loadCart();
  }

  Future<void> loadCart() async {
    // List<String> ids = await CartService.getCart();
    // List<Product> allProducts = await ApiService.getProducts('products');
    // List<Product> allHoodies = await ApiService.getProducts('Hoodies');
    // List<Product> all = [...allProducts, ...allHoodies];
    // List<Product> result = all.where((p) => ids.contains(p.id)).toList();

    // setState(() {
    //   cartIds = ids;
    //   cartProducts = result;
    // });
  }

  double get total =>
      cartProducts.fold(0, (sum, product) => sum + product.price);

  @override
  Widget build(BuildContext context) {
    return cartProducts.isEmpty
        ? Center(
            child: CustomText(
              data: 'Cart is Empty',
              fontSize: 25,
              fontWeight: 200,
              textColor: AppColors.black,
            ),
          )
        : Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.all(8),
                  itemCount: cartProducts.length,
                  itemBuilder: (context, i) {
                    return Card(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        leading: Image.network(
                          cartProducts[i].thumbnail,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                        title: Text(cartProducts[i].title),
                        subtitle: Text('\$${cartProducts[i].price}'),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () async {
                            await CartService.removeFromCart(
                              cartProducts[i].id,
                            );
                            loadCart();
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
              // Total
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.deepGrey,
                      blurRadius: 5,
                      offset: Offset(0, -3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '\$${total.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.purple,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.purple,
                      ),
                      child: Text(
                        'Checkout',
                        style: TextStyle(color: AppColors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
  }
}
