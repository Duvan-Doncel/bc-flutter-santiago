import '../mixins/identifiable.dart';
import '../mixins/timestamped.dart';

// ============================================
// MODEL: Vendor
// Representa un vendedor del Mercado Campesino.
// ============================================
class Vendor with Identifiable, Timestamped {
  @override
  final String id;
  final String name;
  @override
  final DateTime createdAt;
  final String productCategory;
  final bool isActive;

  const Vendor({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.productCategory,
    required this.isActive,
  });

  @override
  String toString() => '#$shortId $name ($productCategory)';
}