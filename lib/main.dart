import 'package:flutter/material.dart';
import 'features/product_feed/views/product_feed_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Commerce TikTok',
      theme: ThemeData.dark(), // Oscuro para estilo TikTok
      home: ProductFeedView(),
    );
  }
}