import '../products/product_entity_response.dart';

class OrderItemEntityResponse {
  final String id;
  final ProductEntityResponse? product;
  final String productName;
  final String productPrice;
  final int quantity;

  OrderItemEntityResponse({
    required this.id,
    this.product,
    required this.productName,
    required this.productPrice,
    required this.quantity,
  });

  factory OrderItemEntityResponse.fromMap(Map<String, dynamic> map) {
    return OrderItemEntityResponse(
      id: map['id'] ?? '',
      product: map['product'] != null
          ? ProductEntityResponse.fromMap(map['product'])
          : null,
      productName: map['product_name'] ?? '',
      productPrice: map['product_price'] ?? '',
      quantity: int.tryParse((map['quantity'] ?? '').toString()) ?? 0,
    );
  }
}
