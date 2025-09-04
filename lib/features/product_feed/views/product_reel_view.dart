
import 'package:flutter/material.dart';
import '../models/product_model.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProductReelView extends StatefulWidget {
  final Product product; // datos del producto

  const ProductReelView({super.key, required this.product});

  @override
  State<ProductReelView> createState() => _ProductReelViewState();
}

class _ProductReelViewState extends State<ProductReelView> {
  bool _isLiked = false;
  int _likeCount = 0;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.product.likes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likeCount = _isLiked ? _likeCount + 1 : _likeCount - 1;
    });
    // Aquí podrías llamar a una API para guardar el like
  }

  void _openComments() {
    // showModalBottomSheet(
    //   context: context,
    //   builder: (context) => CommentsModal(productId: widget.product.id),
    // );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ----- Imagen del producto (full-screen) -----
          Positioned.fill(
            child: Image.network(
              widget.product.imageUrl,
              fit: BoxFit.cover,
            ),
          ),

          // ----- Capa de gradiente para mejorar legibilidad -----
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                ),
              ),
            ),
          ),

// boton de shuffle
    Positioned(
  top: 20,
  right: 30,
  child: Container(
    padding: const EdgeInsets.symmetric(horizontal: 12),
    height: 48,
    decoration: BoxDecoration(
      color: Colors.black.withOpacity(0.5),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          'assets/icons/shuffle.svg',
          width: 24,
          color: Colors.white,
        ),
        const SizedBox(width: 8), // Espacio entre ícono y texto
        const Text(
          "Shuffle",
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  ),
),

    Positioned(
  top: 30,
  left: 20,
  child: Text(
    "Random Products",
    style: TextStyle(
      color: Colors.white,
      fontSize: 22,
      fontWeight: FontWeight.bold,
    ),
  ),
),

          // // ----- Contenido superpuesto (descripción, botones) -----
          Positioned(
  bottom: 50,
  left: 16,
  right: 16,
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Wireless Bluetooth Headphones",
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 8),
      Row(
        children: [
          Text(
            "\$${widget.product.price}",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            "\$79.99",
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 20,
              decoration: TextDecoration.lineThrough,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text(
              "38% OFF",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: 5),
      Text(
        widget.product.description,
        style: const TextStyle(color: Colors.white),
      ),
    ],
  ),
),

          // ----- Botones laterales (likes, comentarios, comprar) -----
          Positioned(
            right: 12,
            bottom: 100,
            child: Column(
              children: [
                // Botón de Like
                Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(75, 158, 158, 158),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                  onPressed: _toggleLike,
                  icon: SvgPicture.asset(
                    _isLiked ? 'assets/icons/like-onpressed.svg' : 'assets/icons/like-nopressend.svg',
                    color: _isLiked ? Colors.red : Colors.white,
                    width: 20,
                  ),
                ),
                ),
                Text(
                  "$_likeCount",
                  style: const TextStyle(color: Colors.white),
                ),

                // Botón de Comentarios
                Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(75, 158, 158, 158),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: _openComments, 
                    icon: SvgPicture.asset('assets/icons/comments.svg', width: 20, color: Colors.white),
                    ),
                ),
                Text(
                  "${widget.product.commentCount}",
                  style: const TextStyle(color: Colors.white),
                ),

                // Botón de Compartir
                Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(75, 158, 158, 158),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: _openComments, 
                    icon: SvgPicture.asset('assets/icons/share.svg', width: 20, color: Colors.white),
                    ),
                ),
              ],
            ),
          ),

          // // ----- Botón de compra flotante -----
          Positioned(
            bottom: 16,
            left: 16,
            right: 90,
            child: ElevatedButton(
              onPressed: () {
                // Lógica para añadir al carrito
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 10),
              ),
              child: const Text(
  "Buy Now",
  style: TextStyle(
    fontSize: 18,
    color: Colors.black, // ← Aquí se cambia el color
  ),
),
            ),
          ),
        ],
      ),
    );
  }

}

