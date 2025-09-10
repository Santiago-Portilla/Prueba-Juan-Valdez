import 'package:flutter_test/flutter_test.dart';
import 'package:app_products/features/products/data/product_dto.dart';

void main() {
  test('fromJson/toJson y toDomain', () {
    final json = {'id': 1, 'name': 'A', 'description': 'd', 'price': 9.5, 'offer': true};
    final dto = ProductDto.fromJson(json);
    expect(dto.id, 1);
    expect(dto.toJson(), json);
    final domain = dto.toDomain();
    expect(domain.name, 'A');
    expect(domain.offer, true);
  });
}
