import 'package:dartz/dartz.dart';

import '../api/end_points_constants.dart';
import '../entities/requests/orders/confirm_order_request.dart';
import '../entities/responses/orders/orders_response.dart';
import '../exceptions/data_exception.dart';
import '../implements/orders_implement.dart';
import 'api_remote.dart';

class OrdersRemote extends OrdersImplement {
  @override
  Future<Either<DataException, bool>> confirmOrder({
    required ConfirmOrderRequest request,
  }) async {
    final response = await ApiRemote.safeApiCall(
      url: EndPointsConstants.createOrder,
      method: HttpMethod.POST,
      body: request.toMap(),
      fromMap: (_) => true,
    );

    return response;
  }

  @override
  Future<Either<DataException, OrdersResponse>> getHistory() async {
    final response = await ApiRemote.safeApiCall(
      url: EndPointsConstants.orders,
      method: HttpMethod.GET,
      fromMap: OrdersResponse.fromMap,
    );

    return response;
  }
}
