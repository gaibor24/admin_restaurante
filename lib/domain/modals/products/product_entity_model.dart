import '../../../data/entities/responses/products/product_entity_response.dart';

class ProductEntityModel {
  final String id;
  final String imageUrl;
  final String name;
  final String description;
  final double price;
  final int quantity;

  ProductEntityModel({
    required this.id,
    required this.imageUrl,
    required this.name,
    required this.description,
    required this.price,
    this.quantity = 1,
  });

  factory ProductEntityModel.fromMap(ProductEntityResponse response) {
    return ProductEntityModel(
      id: response.id,
      imageUrl: response.imageUrl,
      name: response.name,
      description: response.description,
      price: response.price,
    );
  }

  ProductEntityModel copyWith({
    String? id,
    String? imageUrl,
    String? name,
    String? description,
    double? price,
    int? quantity,
  }) {
    return ProductEntityModel(
      id: id ?? this.id,
      imageUrl: imageUrl ?? this.imageUrl,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
    );
  }
}
