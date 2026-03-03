import '../../../data/entities/responses/orders/orders_response.dart';
import 'order_entity_model.dart';

class OrdersModel {
  final List<OrderEntityModel> orders;
  final OrderEntityModel? order;
  final String orderId;
  final String updatedAt;
  final String status;

  OrdersModel({
    required this.orders,
    this.order,
    required this.orderId,
    required this.updatedAt,
    required this.status,
  });

  factory OrdersModel.fromMap(OrdersResponse response) {
    return OrdersModel(
      orders: List<OrderEntityModel>.from(
        response.orders.map<OrderEntityModel>(
          (x) => OrderEntityModel.fromMap(x),
        ),
      ),
      order: response.order != null
          ? OrderEntityModel.fromMap(response.order!)
          : null,
      orderId: response.orderId,
      updatedAt: response.updatedAt,
      status: response.status,
    );
  }
}
