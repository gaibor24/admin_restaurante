import 'package:admin_app/data/entities/requests/products/add_product_request.dart';
import 'package:admin_app/data/exceptions/data_exception.dart';
import 'package:admin_app/data/remotes/products_remote.dart';
import 'package:admin_app/domain/modals/media/photo_entity_model.dart';
import 'package:admin_app/domain/modals/products/products_model.dart';
import 'package:dartz/dartz.dart';

class ProductsRepository {
  final _remote = ProductsRemote();

  Future<Either<DataException, ProductsModel>> getCategories() async {
    final response = await _remote.getCategories();

    return response.fold(
      (l) => Left(l),
      (r) => Right(ProductsModel.fromMap(r)),
    );
  }

  Future<Either<DataException, bool>> addProduct({
    required String name,
    required double price,
    required String category,
    required String description,
    required PhotoEntityModel image,
  }) async {
    final request = AddProductRequest(
      name: name,
      description: description,
      price: 5,
      category: category,
      photo: image,
    );

    final response = await _remote.addProduct(request: request);

    return response.fold((l) => Left(l), (r) => Right(r));
  }
}
