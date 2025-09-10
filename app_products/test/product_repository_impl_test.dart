import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:app_products/features/products/data/product_repository_impl.dart';
import 'package:app_products/features/products/data/product_remote_ds.dart';
import 'package:app_products/features/products/data/product_local_ds.dart';
import 'package:app_products/features/products/data/product_dto.dart';

class _RemoteMock extends Mock implements ProductRemoteDataSource {}
class _LocalMock extends Mock implements ProductLocalDataSource {}

void main() {
  test('getAll mapea a dominio', () async {
    final r = _RemoteMock(); final l = _LocalMock();
    when(() => r.fetchAll()).thenAnswer((_) async =>
      [ProductDto(id:1,name:'A',description:'d',price:9.0,offer:false)]
    );
    final repo = ProductRepositoryImpl(r, l);
    final res = await repo.getAll();
    expect(res.first.name, 'A');
  });

  test('toggleFavorite delega en local', () async {
    final r = _RemoteMock(); final l = _LocalMock();
    when(() => l.toggleFavorite(1)).thenAnswer((_) async {});
    final repo = ProductRepositoryImpl(r, l);
    await repo.toggleFavorite(1);
    verify(() => l.toggleFavorite(1)).called(1);
  });
}
