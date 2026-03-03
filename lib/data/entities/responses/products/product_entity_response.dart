// ignore_for_file: public_member_api_docs, sort_constructors_first
class ProductEntityResponse {
  final String id;
  final String imageUrl;
  final String name;
  final String description;
  final double price;

  ProductEntityResponse({
    required this.id,
    required this.imageUrl,
    required this.name,
    required this.description,
    required this.price,
  });

  factory ProductEntityResponse.fromMap(Map<String, dynamic> map) {
    return ProductEntityResponse(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      imageUrl: map['image_url'] ?? '',
      description: map['description'] ?? '',
      price: double.tryParse((map['price'] ?? '').toString()) ?? 0,
    );
  }
}
