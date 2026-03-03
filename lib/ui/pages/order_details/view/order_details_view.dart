import 'package:flutter/material.dart';

import '../../../../domain/modals/orders/order_entity_model.dart';
import '../../../../presentation/presentation.dart';
import '../../../widgets/layouts/generic_layout.dart';
import '../widgets/order_details_item.dart';

class OrderDetailsView extends StatelessWidget {
  const OrderDetailsView({super.key, required this.order});

  final OrderEntityModel order;

  @override
  Widget build(BuildContext context) {
    return GenericLayout(
      title: 'Detalles del pedido',
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                vertical: 20,
                horizontal: ThemeConstants.paddingHorizontal(context),
              ),
              child: Column(
                spacing: 25,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.comments,
                    style: TextsStyle(
                      context,
                    ).bodyMedium.copyWith(color: AppColors.grey),
                  ),

                  Column(
                    spacing: 12,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Platillos (${order.items.length})',
                        style: TextsStyle(context).title,
                      ),
                      ListView.separated(
                        itemCount: order.items.length,
                        shrinkWrap: true,
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.zero,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 15),
                        itemBuilder: (context, index) {
                          final item = order.items[index];
                          return OrderDetailsItem(item: item);
                        },
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Precio total',
                          style: TextsStyle(context).titleSmall,
                        ),
                      ),
                      Text(
                        StringsUtils.formatPrice(order.totalAmount),
                        style: TextsStyle(context).titleMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
