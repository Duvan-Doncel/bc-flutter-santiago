// ============================================
// MODEL: Product
// Producto que se vende en el Mercado Campesino.
// ============================================
class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final int stock;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
  });
}