// ignore_for_file: public_member_api_docs, sort_constructors_first
import '../../../data/entities/responses/products/product_category_entity_response.dart';
import 'product_entity_model.dart';

class ProductCategoryEntityModel {
  final String categoryId;
  final String name;
  final List<ProductEntityModel> products;

  ProductCategoryEntityModel({
    required this.categoryId,
    required this.name,
    required this.products,
  });

  factory ProductCategoryEntityModel.fromMap(
    ProductCategoryEntityResponse response,
  ) {
    return ProductCategoryEntityModel(
      name: response.name,
      categoryId: response.categoryId,
      products: List<ProductEntityModel>.from(
        response.products.map<ProductEntityModel>(
          (x) => ProductEntityModel.fromMap(x),
        ),
      ),
    );
  }
}
