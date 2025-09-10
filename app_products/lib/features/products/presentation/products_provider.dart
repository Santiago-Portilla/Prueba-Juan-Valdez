import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../products/domain/product.dart';
import '../data/product_repository_impl.dart';

final productsProvider = FutureProvider<List<Product>>((ref) async {
  return ref.watch(productRepoProvider).getAll();
});

final favoritesProvider = FutureProvider<Set<int>>((ref) async {
  return ref.watch(productRepoProvider).getFavorites();
});

final toggleFavoriteProvider = Provider<Future<void> Function(int)>((ref) {
  final repo = ref.watch(productRepoProvider);
  return (int id) async {
    await repo.toggleFavorite(id);
    ref.invalidate(favoritesProvider);
  };
});
