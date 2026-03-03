import 'package:admin_app/data/entities/requests/products/add_product_request.dart';
import 'package:dartz/dartz.dart';

import '../api/end_points_constants.dart';
import '../entities/responses/products/products_response.dart';
import '../exceptions/data_exception.dart';
import '../implements/products_implement.dart';
import 'api_remote.dart';

class ProductsRemote extends ProductsImplement {
  @override
  Future<Either<DataException, ProductsResponse>> getCategories() async {
    final response = await ApiRemote.safeApiCall(
      url: EndPointsConstants.productsByCategory,
      method: HttpMethod.GET,
      fromMap: ProductsResponse.fromMap,
    );

    return response;
  }

  @override
  Future<Either<DataException, bool>> addProduct({
    required AddProductRequest request,
  }) async {
    final data = await request.toMap();

    print('data ==> $data');

    final response = await ApiRemote.safeApiCall(
      url: EndPointsConstants.productCreate,
      method: HttpMethod.POST,
      formData: data,
      fromMap: (_) => true,
    );

    return response;
  }
}
