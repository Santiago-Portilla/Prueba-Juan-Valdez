// test/products_provider_test.dart
import 'package:app_products/features/products/domain/product_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_products/features/products/presentation/products_provider.dart';
import 'package:app_products/features/products/domain/product.dart';
import 'package:app_products/features/products/data/product_repository_impl.dart';

class _RepoFake implements ProductRepository {
  @override Future<List<Product>> getAll() async => [Product(id:1,name:'X',description:'',price:1,offer:false)];
  @override Future<void> delete(int id) async {}
  @override Future<Set<int>> getFavorites() async => {1};
  @override Future<void> toggleFavorite(int id) async {}
}

void main() {
  test('productsProvider entrega lista', () async {
    final container = ProviderContainer(overrides: [
      productRepoProvider.overrideWithValue(_RepoFake()),
    ]);
    final r = await container.read(productsProvider.future);
    expect(r.first.name, 'X');
  });
}
