// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../colors/app_colors.dart';

class AppColorScheme {
  final Color primary;
  final Color scaffold;
  final Color card;
  final Color shadow;
  final Color textPrimary;
  final Color iconColor;
  final Color inactive;
  final Color appBar;
  final Color backgroundColor;

  AppColorScheme({
    required this.primary,
    required this.scaffold,
    required this.card,
    required this.shadow,
    required this.textPrimary,
    required this.iconColor,
    required this.inactive,
    required this.appBar,
    required this.backgroundColor,
  });

  /// ☀️ Tema claro
  factory AppColorScheme.light() {
    return AppColorScheme(
      scaffold: const Color(0xFFF9F9FB),
      primary: AppColors.primary,
      card: Colors.white,
      shadow: Colors.black12,
      textPrimary: Colors.black87,
      iconColor: Colors.black,
      inactive: Colors.grey,
      appBar: Colors.white,
      backgroundColor: Colors.white,
    );
  }

  /// 🌙 Tema oscuro (mejorado)
  factory AppColorScheme.dark() {
    return AppColorScheme(
      scaffold: const Color(0xFF262626),
      primary: AppColors.primary,
      appBar: Colors.black,
      card: const Color(0xFF1F1F22),
      shadow: Colors.black.withOpacity(0.6),
      textPrimary: Colors.white,
      iconColor: Colors.white,
      inactive: Colors.grey.shade500,
      backgroundColor: Colors.black,
    );
  }
}
