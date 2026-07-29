// Smoke test — confirma que fetchVendors() resuelve y que el repositorio
// no explota, sin exigir una suite exhaustiva a un proyecto de semana 1.
import 'package:test/test.dart';
import 'package:domain_modeler_console/services/vendor_repository.dart';

void main() {
  group('VendorRepository', () {
    test('fetchVendors resuelve con al menos un elemento', () async {
      final repository = VendorRepository();
      final vendors = await repository.fetchVendors();
      expect(vendors, isNotEmpty);
    });
  });
}