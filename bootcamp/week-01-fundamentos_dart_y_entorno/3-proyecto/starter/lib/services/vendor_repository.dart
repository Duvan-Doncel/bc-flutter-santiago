import '../models/vendor.dart';

// ============================================
// SERVICE: VendorRepository
// Simula una fuente de datos asíncrona para los vendedores
// del Mercado Campesino.
// ============================================
class VendorRepository {
  /// Obtiene la lista de vendedores.
  Future<List<Vendor>> fetchVendors() {
    return Future.delayed(const Duration(milliseconds: 300), () {
      return <Vendor>[
        Vendor(
          id: 'vendor_001',
          name: 'Finca La Esperanza',
          createdAt: DateTime.now(),
          productCategory: 'Verduras',
          isActive: true,
        ),
        Vendor(
          id: 'vendor_002',
          name: 'Lácteos El Paraíso',
          createdAt: DateTime.now(),
          productCategory: 'Lácteos',
          isActive: true,
        ),
        Vendor(
          id: 'vendor_003',
          name: 'Frutas Doña Rosa',
          createdAt: DateTime.now(),
          productCategory: 'Frutas',
          isActive: false,
        ),
        Vendor(
          id: 'vendor_004',
          name: 'Panadería San José',
          createdAt: DateTime.now(),
          productCategory: 'Panadería',
          isActive: true,
        ),
      ];
    });
  }

  /// Busca un vendedor por id. Retorna `null` si no existe.
  Future<Vendor?> findById(String id) async {
    final vendors = await fetchVendors();
    for (final vendor in vendors) {
      if (vendor.id == id) {
        return vendor;
      }
    }
    return null;
  }
}