class OrderProductRequest {
  final String productId;
  final int quantity;

  OrderProductRequest({required this.productId, required this.quantity});

  Map<String, dynamic> toMap() {
    final result = {'product_id': productId, 'quantity': quantity};

    return result;
  }
}
