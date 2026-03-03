// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../../../../../presentation/presentation.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    this.column,
    this.title = '',
    this.subtitle = '',
    this.isLogo = true,
    this.margin,
    this.onTap,
    this.padding,
  });

  final Widget? column;
  final String title;
  final String subtitle;
  final bool isLogo;
  final EdgeInsets? margin;
  final VoidCallback? onTap;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    double paddingVertical = isLogo ? 40 : 20;

    return CustomCard(
      borderRadius: 30,
      onTap: onTap,
      width: double.infinity,
      backgroundColor: Colors.white.withOpacity(0.2),
      margin:
          margin ??
          EdgeInsets.symmetric(
            horizontal: ThemeConstants.paddingHorizontal(context),
          ),
      padding:
          padding ??
          EdgeInsets.symmetric(vertical: paddingVertical, horizontal: 20),
      boxShadow: [
        BoxShadow(
          color: Colors.blueGrey.withOpacity(0.13),
          offset: const Offset(0, 7),
          blurRadius: 22,
        ),
      ],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 30,
        children: [
          if (title.isNotEmpty || subtitle.isNotEmpty)
            Column(
              spacing: 5,
              children: [
                if (title.isNotEmpty)
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextsStyle(context).titleMedium.copyWith(),
                  ),
                if (subtitle.isNotEmpty)
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: TextsStyle(
                      context,
                    ).bodyMedium.copyWith(color: AppColors.grey),
                  ),
              ],
            ),
          if (column != null) column!,
        ],
      ),
    );
  }
}
