import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/product_model.dart';
import 'package:flutter_application_1/pages/card_product.dart';
import 'package:flutter_application_1/pages/cart.dart';
import 'package:flutter_application_1/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  static final List<Product> _products = [
    Product(id: 1, name: 'Kopi Susu Gula Aren', price: 18000, stock: 25, unit: 'cup'),
    Product(id: 2, name: 'Roti Bakar Coklat', price: 15000, stock: 15, unit: 'porsi'),
    Product(id: 3, name: 'Air Mineral 600ml', price: 5000, stock: 40, unit: 'botol'),
    Product(id: 4, name: 'Nasi Goreng Spesial', price: 25000, stock: 12, unit: 'porsi'),
  ];

  @override
  Widget build(BuildContext context) {
    final totalItems = context.watch<CartProvider>().totalItems;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Produk'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartPage()),
              );
            },
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Text('$totalItems'),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _products.length,
        itemBuilder: (context, index) => CardProduct(product: _products[index]),
      ),
    );
  }
}