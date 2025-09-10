import 'product.dart';

abstract class ProductRepository {
  Future<List<Product>> getAll();
  Future<void> delete(int id);
  Future<void> toggleFavorite(int id);
  Future<Set<int>> getFavorites();
}
