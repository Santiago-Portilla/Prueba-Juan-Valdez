import 'package:flutter_riverpod/flutter_riverpod.dart';

class FeatureFlags {
  final bool offers;
  const FeatureFlags({required this.offers});
}

final featureFlagsProvider = Provider<FeatureFlags>((ref) {
  // Simple (local): cambia a false para ocultar "Ofertas"
  return const FeatureFlags(offers: true);
});
