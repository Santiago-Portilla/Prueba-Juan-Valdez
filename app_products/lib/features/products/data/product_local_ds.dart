import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProductLocalDataSource {
  static const _kFavs = 'favorite_ids';

  Future<Set<int>> getFavorites() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getStringList(_kFavs)?.map(int.parse).toSet() ?? {};
  }

  Future<void> toggleFavorite(int id) async {
    final sp = await SharedPreferences.getInstance();
    final favs = await getFavorites();
    if (favs.contains(id)) {
      favs.remove(id);
    } else {
      favs.add(id);
    }
    await sp.setStringList(_kFavs, favs.map((e) => e.toString()).toList());
  }
}

final localDsProvider = Provider((ref) => ProductLocalDataSource());
