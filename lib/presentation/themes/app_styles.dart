import 'package:flutter/material.dart';

import '../colors/app_colors.dart';

class TextsStyle {
  final BuildContext context;

  TextsStyle(this.context);

  double get width {
    double width = MediaQuery.of(context).size.width;
    if (width > 450) return 450;
    return width;
  }

  ThemeData get theme => Theme.of(context);
  TextTheme get textTheme => theme.textTheme;

  TextStyle get logo => textTheme.titleLarge!.copyWith(
        color: AppColors.primary,
        fontSize: width * 0.15,
      );

  TextStyle get bodySmall => textTheme.bodySmall!.copyWith(
        fontSize: width * 0.032,
        fontWeight: FontWeight.w300,
      );

  TextStyle get bodyMedium => textTheme.bodyMedium!.copyWith(
        fontSize: width * 0.035,
        fontWeight: FontWeight.w500,
      );

  TextStyle get bodyLarge => textTheme.bodyLarge!.copyWith(
        fontSize: width * 0.04,
        fontWeight: FontWeight.bold,
      );

  TextStyle get titleMedium => textTheme.titleMedium!.copyWith(
        fontSize: width * 0.06,
        fontWeight: FontWeight.w800,
      );

  TextStyle get titleSmall => textTheme.titleSmall!.copyWith(
        fontSize: width * 0.044,
        fontWeight: FontWeight.w800,
      );

  TextStyle get hint => textTheme.bodyMedium!.copyWith(
        color: Colors.grey,
        //  fontSize: width * 0.045,
      );

  TextStyle get titleWidget => textTheme.titleMedium!.copyWith(
        fontSize: width * 0.055,
        fontWeight: FontWeight.w800,
      );

  TextStyle get inputs => textTheme.bodyMedium!;

  TextStyle get button =>
      textTheme.bodyLarge!.copyWith(fontSize: 15, fontWeight: FontWeight.w900);

  TextStyle get appBar =>
      titleSmall.copyWith(fontSize: 18, fontWeight: FontWeight.w900);

  TextStyle get bottomModal => titleMedium.copyWith(fontSize: 20);

  TextStyle get title => bodyLarge.copyWith(fontSize: width * 0.038);
}
