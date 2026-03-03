// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../cards/app_card.dart';
import 'generic_layout.dart';

class AuthLayout extends StatelessWidget {
  const AuthLayout({
    super.key,
    this.column,
    required this.title,
    this.subtitle = '',
  });

  final Widget? column;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    double paddingVertical = 25;

    return GenericLayout(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(vertical: paddingVertical),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - (2 * paddingVertical),
              ),
              child: IntrinsicHeight(
                child: Center(
                  child: AppCard(
                    title: title,
                    subtitle: subtitle,
                    column: column,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
