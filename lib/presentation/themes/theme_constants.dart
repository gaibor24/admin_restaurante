import 'package:flutter/material.dart';

/// 🎨 Constantes globales para toda la UI
class ThemeConstants {
  static const double kRadius = 10; // Bordes redondeados base
  static const double kElevation = 4; // Sombras estándar
  static const double kIconSize = 20; // Tamaño general de íconos
  static const double kPadding = 16; // Padding horizontal general
  static const double kSpacing = 12; // Espaciado entre widgets
  static double paddingHorizontal(context) {
    return MediaQuery.of(context).size.width * 0.05;
  }
}
