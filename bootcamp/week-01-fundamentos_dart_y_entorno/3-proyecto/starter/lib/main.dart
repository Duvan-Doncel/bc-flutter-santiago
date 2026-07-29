import 'services/vendor_repository.dart';

// ============================================
// Modelador de Dominio en Consola — Proyecto Semana 1
// Dominio: Mercado Campesino — Vendedores
// ============================================
Future<void> main() async {
  final repository = VendorRepository();

  print('Cargando vendedores del Mercado Campesino...');

  final vendors = await repository.fetchVendors();

  if (vendors.isEmpty) {
    print('No hay vendedores registrados.');
  } else {
    print('Vendedores encontrados: ${vendors.length}');
    for (final vendor in vendors) {
      print(vendor);
    }
  }

  print('\n--- Buscando vendedor existente (vendor_002) ---');
  final found = await repository.findById('vendor_002');
  if (found != null) {
    print('Encontrado: $found');
  } else {
    print('No se encontró el vendedor.');
  }

  print('\n--- Buscando vendedor inexistente (vendor_999) ---');
  final notFound = await repository.findById('vendor_999');
  if (notFound != null) {
    print('Encontrado: $notFound');
  } else {
    print('No se encontró el vendedor.');
  }
}