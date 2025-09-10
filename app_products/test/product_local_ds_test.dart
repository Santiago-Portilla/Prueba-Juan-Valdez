import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:app_products/features/products/data/product_local_ds.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('toggleFavorite agrega y quita', () async {
    SharedPreferences.setMockInitialValues({});
    final ds = ProductLocalDataSource();
    expect(await ds.getFavorites(), isEmpty);

    await ds.toggleFavorite(42);
    expect(await ds.getFavorites(), contains(42));

    await ds.toggleFavorite(42);
    expect(await ds.getFavorites(), isNot(contains(42)));
  });
}
