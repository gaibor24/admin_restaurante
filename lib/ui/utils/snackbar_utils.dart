import 'package:flutter/material.dart';

import '../../../../../presentation/presentation.dart';

class SnackBarUtils {
  static Future<void> snackBarGeneric(
    BuildContext context, {
    String title = '',
    String value = '',
    Color? valueColor,
    Color? backgroundColor,
    String? icon,
  }) async {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);
    final textTheme = TextsStyle(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        behavior: SnackBarBehavior.floating,
        backgroundColor: backgroundColor ?? theme.cardColor,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 15,
          children: [
            Column(
              spacing: 10,
              children: [
                if (title.isNotEmpty)
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: textTheme.titleMedium,
                  ),
                Text(
                  '${value.isEmpty ? 'Ocurrió un error' : value}.',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium.copyWith(color: AppColors.grey),
                ),
              ],
            ),
            CustomButton(
              width: size.width,
              value: 'Aceptar',
              onTap: () => ScaffoldMessenger.of(context).hideCurrentSnackBar(),
            ),
          ],
        ),
      ),
    );
  }
}
