import '../models/product.dart';

// ============================================
// DATA: sampleProducts
// Productos de ejemplo del Mercado Campesino.
// ============================================
const List<Product> sampleProducts = [
  Product(
    id: 'product_001',
    name: 'Tomate chonto',
    description: 'Tomate fresco cosechado en la vereda',
    price: 2500,
    stock: 40,
  ),
  Product(
    id: 'product_002',
    name: 'Queso campesino',
    description: 'Queso fresco artesanal, bolsa de 500g',
    price: 12000,
    stock: 15,
  ),
  Product(
    id: 'product_003',
    name: 'Mora de Castilla',
    description: 'Mora fresca, canasta de 1kg',
    price: 6000,
    stock: 25,
  ),
  Product(
    id: 'product_004',
    name: 'Pan campesino',
    description: 'Pan artesanal horneado en leña',
    price: 3000,
    stock: 30,
  ),
];