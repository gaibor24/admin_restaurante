import 'order_item_entity_response.dart';

class OrderEntityResponse {
  final String id;
  final String table;
  final String createdAt;
  final String updatedAt;
  final String comments;
  final String status;
  final List<OrderItemEntityResponse> items;
  final double totalAmount;
  final String colorStatus;

  OrderEntityResponse({
    required this.id,
    required this.table,
    required this.createdAt,
    required this.updatedAt,
    required this.comments,
    required this.status,
    required this.items,
    required this.totalAmount,
    required this.colorStatus,
  });

  factory OrderEntityResponse.fromMap(Map<String, dynamic> map) {
    return OrderEntityResponse(
      id: map['id'] ?? '',
      table: map['table'] ?? '',
      createdAt: map['created_at'] ?? '',
      updatedAt: map['updated_at'] ?? '',
      status: map['status_es'] ?? '',
      colorStatus: map['color_status'] ?? '',
      comments: map['comments'] ?? '',
      items: List<OrderItemEntityResponse>.from(
        ((map['items'] ?? []) as List).map<OrderItemEntityResponse>(
          (x) => OrderItemEntityResponse.fromMap(x),
        ),
      ),
      totalAmount: double.tryParse((map['total_amount'] ?? '').toString()) ?? 0,
    );
  }
}
