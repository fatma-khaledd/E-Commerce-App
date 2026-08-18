
class Product {
  final String id;
  final String title;
  final double price;
  final List<String> images;
  final String description;
  final String thumbnail;
  final String category;
  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.thumbnail,
    required this.images,
    required this.category
  });
  factory Product.fromJson(Map<String, dynamic> json, String productID) {
    return Product(
      id: productID,
      title: json['title'],
      price: json['price'].toDouble(),
      description: json['description'],
      category: json['category'],
      thumbnail: json['thumbnail'],
      images: [],
    );
  }

}
