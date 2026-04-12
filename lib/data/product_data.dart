class Product {
  final String id;
  final String title;
  final double price;
  final List<String> images;
  final String description;
  final String thumbnail;
  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.thumbnail,
    required this.images,
  });
  factory Product.fromJson(Map<String, dynamic> json) {
  return Product(
    id: json['id'].toString(),
    title: json['title'],
    price:json['price'].toDouble(),
    description: json['description'],
    thumbnail:json['thumbnail'],
    images:[]
  );
}
}
