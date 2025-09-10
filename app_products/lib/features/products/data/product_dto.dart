import '../../products/domain/product.dart';

class ProductDto {
  final int? id;
  final String name;
  final String description;
  final double price;
  final bool offer;

  ProductDto({this.id, required this.name, required this.description, required this.price, required this.offer});

  factory ProductDto.fromJson(Map<String, dynamic> j) => ProductDto(
    id: j['id'],
    name: j['name'],
    description: j['description'],
    price: (j['price'] as num).toDouble(),
    offer: j['offer'] == true,
  );

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'description': description, 'price': price, 'offer': offer};

  Product toDomain() => Product(
    id: id ?? -1,
    name: name,
    description: description,
    price: price,
    offer: offer,
  );
}
