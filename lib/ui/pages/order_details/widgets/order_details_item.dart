import 'package:flutter/material.dart';

import '../../../../domain/modals/orders/order_item_entity_model.dart';
import '../../../../presentation/presentation.dart';

class OrderDetailsItem extends StatelessWidget {
  const OrderDetailsItem({super.key, required this.item});

  final OrderItemEntityModel item;

  @override
  Widget build(BuildContext context) {
    final width = TextsStyle(context).width;
    return CustomCard(
      backgroundColor: Colors.white,
      padding: EdgeInsets.all(10),
      shadowType: CardShadowType.low,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          CustomCard(
            width: width * 0.25,
            height: width * 0.25,
            backgroundColor: Colors.black,
          ),
          Expanded(
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  spacing: 5,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.productName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextsStyle(context).bodyLarge,
                    ),
                    if ((item.product?.description ?? '').isNotEmpty)
                      Text(
                        item.product?.description ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextsStyle(
                          context,
                        ).bodySmall.copyWith(color: Colors.grey),
                      ),

                    Text(
                      'Cantidad: ${item.quantity}',
                      style: TextsStyle(context).bodyMedium,
                    ),
                  ],
                ),
                Text(
                  StringsUtils.formatPrice(
                    double.tryParse(item.productPrice) ?? 0,
                  ),
                  style: TextsStyle(context).titleMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
