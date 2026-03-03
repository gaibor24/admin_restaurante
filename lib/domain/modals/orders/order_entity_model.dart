// ignore_for_file: public_member_api_docs, sort_constructors_first

import '../../../data/entities/responses/orders/order_entity_response.dart';
import 'order_item_entity_model.dart';

class OrderEntityModel {
  final String id;
  final String table;
  final String createdAt;
  final String updatedAt;
  final String comments;
  final String status;
  final List<OrderItemEntityModel> items;
  final double totalAmount;
  final String colorStatus;

  OrderEntityModel({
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

  factory OrderEntityModel.fromMap(OrderEntityResponse response) {
    return OrderEntityModel(
      id: response.id,
      table: response.table,
      createdAt: response.createdAt,
      status: response.status,
      updatedAt: response.updatedAt,
      comments: response.comments,
      items: List<OrderItemEntityModel>.from(
        response.items.map<OrderItemEntityModel>(
          (x) => OrderItemEntityModel.fromMap(x),
        ),
      ),
      totalAmount: response.totalAmount,
      colorStatus: response.colorStatus,
    );
  }

  OrderEntityModel copyWith({
    String? id,
    String? table,
    String? createdAt,
    String? updatedAt,
    String? comments,
    String? status,
    List<OrderItemEntityModel>? items,
    double? totalAmount,
    String? colorStatus,
  }) {
    return OrderEntityModel(
      id: id ?? this.id,
      table: table ?? this.table,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      comments: comments ?? this.comments,
      status: status ?? this.status,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      colorStatus: colorStatus ?? this.colorStatus,
    );
  }
}
