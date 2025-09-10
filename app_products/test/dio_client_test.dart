import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_products/core/dio_client.dart';

void main() {
  test('dioProvider crea un Dio con baseUrl por defecto', () {
    final container = ProviderContainer();
    final dio = container.read(dioProvider);
    expect(dio.options.baseUrl, isNotEmpty); // debería ser http://localhost:8080 si no pasas dart-define
  });
}
