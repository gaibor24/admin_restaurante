import 'product_entity_response.dart';

class ProductCategoryEntityResponse {
  final String categoryId;
  final String name;
  final List<ProductEntityResponse> products;

  ProductCategoryEntityResponse({
    required this.categoryId,
    required this.name,
    required this.products,
  });

  factory ProductCategoryEntityResponse.fromMap(Map<String, dynamic> map) {
    return ProductCategoryEntityResponse(
      categoryId: map['category_id'] ?? '',
      name: map['category'] ?? '',
      products: List<ProductEntityResponse>.from(
        (map['products'] as List).map<ProductEntityResponse>(
          (x) => ProductEntityResponse.fromMap(x),
        ),
      ),
    );
  }
}
