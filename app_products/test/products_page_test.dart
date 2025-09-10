import 'package:app_products/features/products/domain/product_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_products/features/products/presentation/products_page.dart';
import 'package:app_products/features/products/data/product_repository_impl.dart';
import 'package:app_products/features/products/domain/product.dart';

class _RepoFake implements ProductRepository {
  @override Future<List<Product>> getAll() async => [Product(id:1,name:'Z',description:'desc',price:3.5,offer:true)];
  @override Future<void> delete(int id) async {}
  @override Future<Set<int>> getFavorites() async => {};
  @override Future<void> toggleFavorite(int id) async {}
}

void main() {
  testWidgets('renderiza lista con un producto', (tester) async {
    await tester.pumpWidget(ProviderScope(
      overrides: [productRepoProvider.overrideWithValue(_RepoFake())],
      child: const MaterialApp(home: ProductsPage()),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Productos'), findsOneWidget);
    expect(find.text('Z'), findsOneWidget);
  });
}
