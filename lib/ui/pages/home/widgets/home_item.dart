import 'package:admin_app/domain/modals/orders/order_entity_model.dart';
import 'package:admin_app/presentation/presentation.dart';
import 'package:flutter/material.dart';

import '../../order_details/view/order_details_view.dart';

class HomeItem extends StatelessWidget {
  const HomeItem({super.key, required this.item});

  final OrderEntityModel item;

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => OrderDetailsView(order: item),
          ),
        );
      },
      margin: EdgeInsets.symmetric(
        horizontal: ThemeConstants.paddingHorizontal(context),
      ),
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
      backgroundColor: Colors.white,
      shadowType: CardShadowType.low,
      child: Column(
        spacing: 6,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              item.status,
              style: TextsStyle(context).bodyMedium.copyWith(
                color: AppColors.hexToColor(item.colorStatus),
              ),
            ),
          ),
          _item(
            context,
            title: 'Fecha',
            value: StringsUtils.formatDate(item.createdAt),
          ),
          _item(
            context,
            title: 'Hora',
            value: StringsUtils.formatTime(item.createdAt),
          ),
          _item(
            context,
            title: 'Total de productos',
            value: item.items.length.toString(),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              StringsUtils.formatPrice(item.totalAmount),
              style: TextsStyle(context).titleMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(
    BuildContext context, {
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Text(
          '$title: ',
          style: TextsStyle(context).bodySmall.copyWith(color: AppColors.grey),
        ),
        Text(value, style: TextsStyle(context).bodyMedium),
      ],
    );
  }
}
