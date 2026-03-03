import 'package:admin_app/data/entities/requests/orders/confirm_order_request.dart';
import 'package:admin_app/data/entities/requests/orders/order_product_request.dart';
import 'package:admin_app/data/remotes/orders_remote.dart';
import 'package:admin_app/domain/modals/orders/orders_model.dart';
import 'package:admin_app/domain/modals/products/product_entity_model.dart';
import 'package:admin_app/domain/modals/user/user_entity_model.dart';
import 'package:dartz/dartz.dart';

import '../../data/exceptions/data_exception.dart';

class OrdersRepository {
  final _remote = OrdersRemote();

  Future<Either<DataException, bool>> confirmOrder({
    required UserEntityModel user,
    required List<ProductEntityModel> products,
    required String table,
    required String comment,
  }) async {
    final items = products.map((e) {
      return OrderProductRequest(productId: e.id, quantity: e.quantity);
    }).toList();

    final request = ConfirmOrderRequest(
      userId: user.userId,
      products: items,
      table: table,
      comment: comment,
    );

    final response = await _remote.confirmOrder(request: request);
    return response.fold((l) => Left(l), (r) => Right(r));
  }

  Future<Either<DataException, OrdersModel>> getHistory() async {
    final response = await _remote.getHistory();
    return response.fold((l) => Left(l), (r) => Right(OrdersModel.fromMap(r)));
  }
}
