import 'package:app_products/battery/battery_channel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/feature_flags.dart';
import 'products_provider.dart';

class ProductsPage extends ConsumerWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productsProvider);
    final favsAsync = ref.watch(favoritesProvider);
    final flags = ref.watch(featureFlagsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Productos')),
      body: productsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (products) {
          final favs = favsAsync.value ?? <int>{};
          final offers = flags.offers ? products.where((p) => p.offer).toList() : [];

          return ListView(
            children: [
              if (flags.offers)
                ListTile(
                  title: const Text('Ofertas'),
                  subtitle: Text('${offers.length} disponibles'),
                ),
              ...products.map((p) => ListTile(
                    title: Text(p.name),
                    subtitle: Text('${p.description}\n\$${p.price.toStringAsFixed(2)}'),
                    isThreeLine: true,
                    trailing: IconButton(
                      icon: Icon(favs.contains(p.id) ? Icons.favorite : Icons.favorite_border),
                      onPressed: () async {
                        await ref.read(toggleFavoriteProvider)(p.id);
                      },
                    ),
                  )),
            ],
          );
        },
      ),
      // 👇 Aquí agregamos el botón flotante
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final level = await BatteryChannel.level();
          // Muestra un mensaje en la parte inferior con el nivel de batería
          // ignore: use_build_context_synchronously
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Batería: $level%')),
          );
        },
        child: const Icon(Icons.battery_full),
      ),
    );
  }
}