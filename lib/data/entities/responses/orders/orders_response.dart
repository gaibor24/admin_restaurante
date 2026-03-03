// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'order_entity_response.dart';

class OrdersResponse {
  final List<OrderEntityResponse> orders;
  final OrderEntityResponse? order;
  final String orderId;
  final String updatedAt;
  final String status;

  OrdersResponse({
    required this.orders,
    this.order,
    required this.orderId,
    required this.updatedAt,
    required this.status,
  });

  factory OrdersResponse.fromMap(Map<String, dynamic> map) {
    return OrdersResponse(
      orders: List<OrderEntityResponse>.from(
        ((map['orders'] ?? []) as List).map<OrderEntityResponse>(
          (x) => OrderEntityResponse.fromMap(x),
        ),
      ),
      order: map['order'] != null
          ? OrderEntityResponse.fromMap(map['order'])
          : null,
      orderId: map['order_id'] ?? '',
      updatedAt: map['updated_at'] ?? '',
      status: (map['status'] ?? '').toString(),
    );
  }
}
