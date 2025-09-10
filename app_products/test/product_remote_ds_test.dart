import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dio/dio.dart';
import 'package:app_products/features/products/data/product_remote_ds.dart';

class _DioMock extends Mock implements Dio {}
void main() {
  test('fetchAll devuelve lista', () async {
    final dio = _DioMock();
    when(() => dio.get(any())).thenAnswer((_) async => Response(
      data: [
        {'id':1,'name':'A','description':'d','price':10,'offer':true}
      ],
      statusCode: 200,
      requestOptions: RequestOptions(path: '/api/products'),
    ));
    final ds = ProductRemoteDataSource(dio);
    final r = await ds.fetchAll();
    expect(r.first.name, 'A');
  });

  test('delete llama endpoint', () async {
    final dio = _DioMock();
    when(() => dio.delete('/api/products/1')).thenAnswer((_) async => Response(
      data: null, statusCode: 204, requestOptions: RequestOptions(path: '/api/products/1'),
    ));
    final ds = ProductRemoteDataSource(dio);
    await ds.delete(1);
    verify(() => dio.delete('/api/products/1')).called(1);
  });
}
