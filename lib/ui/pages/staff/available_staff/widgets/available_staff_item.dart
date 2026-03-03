import 'package:admin_app/domain/modals/user/user_entity_model.dart';
import 'package:admin_app/presentation/presentation.dart';
import 'package:flutter/material.dart';

class AvailableStaffItem extends StatelessWidget {
  const AvailableStaffItem({super.key, required this.item});

  final UserEntityModel item;

  @override
  Widget build(BuildContext context) {
    final style = TextsStyle(context);

    return Column(
      spacing: 10,
      children: [
        Expanded(
          child: CustomCard(
            backgroundColor: Colors.black,
            height: double.infinity,
            width: double.infinity,
            child: CustomImageCache(
              url: item.imageUrl,
              height: double.infinity,
              width: double.infinity,
            ),
          ),
        ),
        Text(
          '${item.firstName} ${item.lastName}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: style.bodyLarge,
        ),
      ],
    );
  }
}
