import 'package:flutter/material.dart';
import '../data/cart_service.dart';
import '../data/product_data.dart';
import '../data/api_service.dart';
import '/screens/whishlist_page.dart';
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
    List<String> ids = await CartService.getCart();
    List<Product> allProducts = await ApiService.getProducts('products');
    List<Product> allHoodies = await ApiService.getProducts('Hoodies');
    List<Product> all = [...allProducts, ...allHoodies];
    List<Product> result = all.where((p) => ids.contains(p.id)).toList();

    setState(() {
      cartIds = ids;
      cartProducts = result;
    });
  }

  double get total =>
      cartProducts.fold(0, (sum, product) => sum + product.price);

  @override
  Widget build(BuildContext context) {
    return cartProducts.isEmpty
        ? Center(child: Text('Cart is Empty'))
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
                            await CartService.removeFromCart(cartProducts[i].id);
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
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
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
                        color: Colors.purple,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                      ),
                      child: Text(
                        'Checkout',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
  }
}