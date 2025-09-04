class Product {
  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final String description;
  final int likes;
  final int commentCount;

  Product({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.description,
    this.likes = 0,
    this.commentCount = 0,
  });
}