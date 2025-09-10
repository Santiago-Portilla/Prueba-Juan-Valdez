import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/dio_client.dart';
import 'product_dto.dart';

class ProductRemoteDataSource {
  ProductRemoteDataSource(this._dio);
  final Dio _dio;

  Future<List<ProductDto>> fetchAll() async {
    final r = await _dio.get('/api/products');
    final list = (r.data as List).map((e) => ProductDto.fromJson(e)).toList();
    return list;
  }

  Future<ProductDto> create(ProductDto dto) async {
    final r = await _dio.post('/api/products', data: dto.toJson());
    return ProductDto.fromJson(r.data);
  }

  Future<void> update(int id, ProductDto dto) async {
    await _dio.put('/api/products/$id', data: dto.toJson());
  }

  Future<void> delete(int id) async {
    await _dio.delete('/api/products/$id');
  }
}

final remoteDsProvider = Provider((ref) => ProductRemoteDataSource(ref.watch(dioProvider)));
