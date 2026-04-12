import 'package:flutter/material.dart';
import '../data/api_service.dart';
import '../data/product_data.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late TabController _tabController;
  final List<String> myCategories = ["Bags", "Hoodies", "Shoes"];
  List categories = [];
  List<Product> currentProducts = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: myCategories.length, vsync: this);

    // جيبي الشنط أول ما الصفحة تفتح
    ApiService.getProductsByCategory('products', 'bags').then((List<Product> data) {
      setState(() {
        currentProducts = data;
      });
    });

    // جيبي الكاتيجوريز
    ApiService.getCategories().then((data) {
      setState(() {
        categories = data;
      });

      _tabController.addListener(() {
        if (!_tabController.indexIsChanging) {
          if (_tabController.index == 0) {
            ApiService.getProductsByCategory('products', 'bags').then((List<Product> data) {
              setState(() => currentProducts = data);
            });
          }
          if (_tabController.index == 1) {
            ApiService.getProductsByCategory('Hoodies', 'hoodies').then((List<Product> data) {
              setState(() => currentProducts = data);
            });
          }
          if (_tabController.index == 2) {
            ApiService.getProductsByCategory('Hoodies', 'shoes').then((List<Product> data) {
              setState(() => currentProducts = data);
            });
          }
        }
      });
    }).catchError((error) {
      print('Error: $error');
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment :MainAxisAlignment.center,
      children: [
        TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: myCategories.map((name) => Tab(text: name)).toList(),
          labelColor: Colors.purple,
        ),
        Expanded(
          child: currentProducts.isEmpty
              ? Center(child: CircularProgressIndicator())
              : GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                  itemCount: currentProducts.length,
                  itemBuilder: (BuildContext context, int i) {
                    return IconButton(
                      onPressed: () {},
                      style: IconButton.styleFrom(
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                      ),
                      icon: Image.network(currentProducts[i].thumbnail),
                    );
                  },
                ),
        ),
      ],
    );
  }
}