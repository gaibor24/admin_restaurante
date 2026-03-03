import 'package:dartz/dartz.dart';

import '../entities/requests/products/add_product_request.dart';
import '../entities/responses/products/products_response.dart';
import '../exceptions/data_exception.dart';

abstract class ProductsImplement {
  Future<Either<DataException, ProductsResponse>> getCategories();

  Future<Either<DataException, bool>> addProduct({
    required AddProductRequest request,
  });
}
