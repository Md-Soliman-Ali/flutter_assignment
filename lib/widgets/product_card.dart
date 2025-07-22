import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String title;
  final int price;
  final int originalPrice;
  final double rating;
  final int reviews;
  final String image;

  const ProductCard({
    super.key,
    required this.title,
    required this.price,
    required this.originalPrice,
    required this.rating,
    required this.reviews,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 173,
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(image, height: 110, fit: BoxFit.contain),
          const SizedBox(height: 15),
          Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("₹ $price", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(width: 8), // spacing between price and original
              Text(
                "₹ $originalPrice",
                style: const TextStyle(
                  fontSize: 12,
                  decoration: TextDecoration.lineThrough,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                "20% Off",
                style: TextStyle(fontSize: 12, color: Colors.purple, fontWeight: FontWeight.w500),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.orange, size: 16),
              Text("$rating ($reviews)", style: const TextStyle(fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }
}
