// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'product_category_entity_response.dart';

class ProductsResponse {
  final List<ProductCategoryEntityResponse> categories;

  ProductsResponse({required this.categories});

  factory ProductsResponse.fromMap(Map<String, dynamic> map) {
    return ProductsResponse(
      categories: List<ProductCategoryEntityResponse>.from(
        (map['data'] as List).map<ProductCategoryEntityResponse>(
          (x) => ProductCategoryEntityResponse.fromMap(x),
        ),
      ),
    );
  }
}
