import 'order_product_request.dart';

class ConfirmOrderRequest {
  final String userId;
  final String table;
  final String comment;
  final List<OrderProductRequest> products;

  ConfirmOrderRequest({
    required this.userId,
    required this.products,
    required this.table,
    required this.comment,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'waiter_id': userId,
      'table': table,
      'comments': comment,
      'items': products.map((x) => x.toMap()).toList(),
    };
  }
}
