import 'package:dartz/dartz.dart';

import '../entities/requests/orders/confirm_order_request.dart';
import '../entities/responses/orders/orders_response.dart';
import '../exceptions/data_exception.dart';

abstract class OrdersImplement {
  Future<Either<DataException, bool>> confirmOrder({
    required ConfirmOrderRequest request,
  });

  Future<Either<DataException, OrdersResponse>> getHistory();
}
