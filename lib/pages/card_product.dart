import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/product_model.dart';
import 'package:flutter_application_1/providers/cart_provider.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class CardProduct extends StatelessWidget {
  final Product product;

  const CardProduct({super.key, required this.product});

  String _formatRupiah(double value) {
    return NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(value);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(product.name),
        subtitle: Text(
          '${_formatRupiah(product.price)} • Stok: ${product.stock} ${product.unit ?? ''}',
        ),
        trailing: FilledButton(
          onPressed: () => context.read<CartProvider>().addProduct(product),
          child: const Text('Tambah'),
        ),
      ),
    );
  }
}