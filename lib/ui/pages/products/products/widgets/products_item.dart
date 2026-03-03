// ignore_for_file: use_build_context_synchronously

import 'package:admin_app/domain/modals/products/product_entity_model.dart';
import 'package:admin_app/presentation/customs/customs.dart';
import 'package:admin_app/presentation/themes/themes.dart';
import 'package:admin_app/presentation/utils/strings_utils.dart';
import 'package:flutter/material.dart';

class ProductsItem extends StatelessWidget {
  const ProductsItem({super.key, required this.item});

  final ProductEntityModel item;

  @override
  Widget build(BuildContext context) {
    final width = TextsStyle(context).width;

    return CustomCard(
      backgroundColor: Colors.white,
      margin: EdgeInsets.symmetric(
        horizontal: ThemeConstants.paddingHorizontal(context),
      ),
      padding: EdgeInsets.all(10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          CustomCard(
            width: width * 0.25,
            height: width * 0.25,
            backgroundColor: Colors.black,
            child: CustomImageCache(
              url: item.imageUrl,
              width: width * 0.25,
              height: width * 0.25,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  spacing: 5,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextsStyle(context).bodyLarge,
                    ),
                    Text(
                      item.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextsStyle(
                        context,
                      ).bodySmall.copyWith(color: Colors.grey),
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        StringsUtils.formatPrice(item.price),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextsStyle(context).titleMedium,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
