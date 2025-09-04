import 'package:flutter/material.dart';
import '../models/product_model.dart';
import 'product_reel_view.dart';

class ProductFeedView extends StatelessWidget {
  final List<Product> products = [
    Product(
      id: "1",
      name: "Wireless Bluetooth Headphones",
      imageUrl: "https://images-cdn.ubuy.co.in/6539a3bfd5f7ea4c112b3d79-j-ver-men-39-s-dress-shirts-solid-long.jpg",
      price: 49.99,
      description: "",
      likes: 0,
    ),
    Product(
      id: "1",
      name: "Wireless Bluetooth Headphones",
      imageUrl: "https://images-cdn.ubuy.co.in/6539a3bfd5f7ea4c112b3d79-j-ver-men-39-s-dress-shirts-solid-long.jpg",
      price: 49.99,
      description: "",
      likes: 0,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.vertical,
      itemCount: products.length,
      itemBuilder: (context, index) {
        return ProductReelView(product: products[index]);
      },
    );
  }
}