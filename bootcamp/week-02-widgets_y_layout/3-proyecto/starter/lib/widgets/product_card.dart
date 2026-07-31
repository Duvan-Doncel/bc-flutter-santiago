import 'package:flutter/material.dart';
import '../models/product.dart';

// ============================================
// WIDGET: ProductCard
// Tarjeta reutilizable para mostrar un Product en la lista.
// ============================================
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, this.onTap});
  final Product product;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onTap,
        leading: const CircleAvatar(child: Icon(Icons.shopping_basket)),
        title: Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(product.description, maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: Text('\$${product.price.toStringAsFixed(0)}'),
      ),
    );
  }
}