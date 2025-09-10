import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:app_products/features/products/data/product_repository_impl.dart';
import 'package:app_products/features/products/data/product_local_ds.dart';
import 'package:app_products/features/products/data/product_remote_ds.dart';
import 'package:app_products/features/products/data/product_dto.dart';

class _RemoteMock extends Mock implements ProductRemoteDataSource {}
class _LocalMock extends Mock implements ProductLocalDataSource {}

void main() {
  test('getAll devuelve lista', () async {
    final r = _RemoteMock(); final l = _LocalMock();
    when(() => r.fetchAll()).thenAnswer((_) async => [ProductDto(id: 1, name: 'A', description: 'x', price: 1.0, offer: false)]);
    final repo = ProductRepositoryImpl(r, l);
    final items = await repo.getAll();
    expect(items, isNotEmpty);
  });
}
