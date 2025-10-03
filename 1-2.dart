import 'package:flutter/material.dart';

void main() {
  runApp(const ProductCard("Sample Product", 29.99));
}

class ProductCard extends StatelessWidget {
  final String productName;
  final double price;

  const ProductCard({super.key, required this.productName, required this.price});
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(productName, style: const TextStyle(fontSize: 10)),
            Text('\$${price.toStringAsFixed(2)}'),
          ],
        ),
      ),
    );
  }
}
