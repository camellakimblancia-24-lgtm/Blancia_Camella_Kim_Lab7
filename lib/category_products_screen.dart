import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'product_data.dart';

class CategoryProductsScreen extends StatelessWidget {
  final String category;

  const CategoryProductsScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final List<Product> filteredProducts = products.isNotEmpty
        ? products
        : allProducts.where((product) => product.category == category).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF7F2F4),
      appBar: AppBar(
        title: Text(category),
        backgroundColor: const Color(0xFFF7F2F4),
      ),
      body: ListView.builder(
        itemCount: filteredProducts.length,
        itemBuilder: (context, index) {
          final product = filteredProducts[index];
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: Icon(product.icon, color: const Color(0xFF6A5362)),
              title: Text(
                product.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF2C2125),
                ),
              ),
              subtitle: Text(
                product.category,
                style: const TextStyle(color: Color(0xFF776A70)),
              ),
              trailing: Text(
                '₱${product.price.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Color(0xFF4B3542),
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailScreen(product: product),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

