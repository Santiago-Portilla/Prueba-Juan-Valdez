import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/product.dart';
import '../domain/product_repository.dart';
import 'product_local_ds.dart';
import 'product_remote_ds.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remote;
  final ProductLocalDataSource local;

  ProductRepositoryImpl(this.remote, this.local);

  @override
  Future<List<Product>> getAll() async {
    final dtos = await remote.fetchAll();
    return dtos.map((e) => e.toDomain()).toList();
  }

  @override
  Future<void> delete(int id) => remote.delete(id);

  @override
  Future<Set<int>> getFavorites() => local.getFavorites();

  @override
  Future<void> toggleFavorite(int id) => local.toggleFavorite(id);
}

final productRepoProvider = Provider<ProductRepository>((ref) {
  return ProductRepositoryImpl(ref.watch(remoteDsProvider), ref.watch(localDsProvider));
});
