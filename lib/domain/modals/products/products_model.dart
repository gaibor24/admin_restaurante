// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:admin_app/data/entities/responses/products/products_response.dart';

import 'product_category_entity_model.dart';

class ProductsModel {
  final List<ProductCategoryEntityModel> categories;

  ProductsModel({required this.categories});

  factory ProductsModel.fromMap(ProductsResponse response) {
    return ProductsModel(
      categories: List<ProductCategoryEntityModel>.from(
        response.categories.map<ProductCategoryEntityModel>(
          (x) => ProductCategoryEntityModel.fromMap(x),
        ),
      ),
    );
  }
}
