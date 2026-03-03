import '../../../data/entities/responses/orders/order_item_entity_response.dart';
import '../products/product_entity_model.dart';

class OrderItemEntityModel {
  final String id;
  final ProductEntityModel? product;
  final String productName;
  final String productPrice;
  final int quantity;

  OrderItemEntityModel({
    required this.id,
    this.product,
    required this.productName,
    required this.productPrice,
    required this.quantity,
  });

  factory OrderItemEntityModel.fromMap(OrderItemEntityResponse response) {
    return OrderItemEntityModel(
      id: response.id,
      product: response.product != null
          ? ProductEntityModel.fromMap(response.product!)
          : null,
      productName: response.productName,
      productPrice: response.productPrice,
      quantity: response.quantity,
    );
  }
}
