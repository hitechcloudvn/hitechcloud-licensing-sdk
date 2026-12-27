// Example: credentials come from HITECHCLOUD_LICENSING_KEY / HITECHCLOUD_LICENSING_SECRET.
// Run: dart run example/example.dart
import 'package:hitechcloud_licensing/hitechcloud_licensing.dart';

Future<void> main() async {
  final client = Licensing();
  try {
    final result = await client.products.listProducts();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
