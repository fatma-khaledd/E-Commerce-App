import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'product_data.dart';

class ApiService {
  static Future<List<Product>> getProducts(String endpoint) async {
    final response = await http.get(
      Uri.parse('https://69da76b226585bd92dd3e812.mockapi.io/api/$endpoint'),
    );
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      List<Product> result = [];
      for (var e in data) {
        result.add(Product.fromJson(e));
      }
      return result;
    } else {
      throw Exception('Error in Fetch Data');
    }
  }

static Future<List> getCategories() async {
  List categories = ['bags'];
  
  final response = await http.get(
    Uri.parse('https://69da76b226585bd92dd3e812.mockapi.io/api/Hoodies'),
  );
  if (response.statusCode == 200) {
    final List data = jsonDecode(response.body);
    for (var product in data) {
      if (!categories.contains(product['category'])) {
        categories.add(product['category']);
      }
    }
  }
  return categories;
}

  static Future<List<Product>> getProductsByCategory(String endpoint,String category) async {
    final response = await http.get(
      Uri.parse('https://69da76b226585bd92dd3e812.mockapi.io/api/$endpoint'),
    );
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      List<Product> result = [];
      for (var e in data) {
        if(e['category'].toString().toLowerCase() == category.toLowerCase())  {

          result.add(Product.fromJson(e));
        }
      }
      return result;
    } else {
      throw Exception('Error in Fetch Data');
    }
  }
}

