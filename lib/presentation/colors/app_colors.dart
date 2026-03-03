// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class AppColors {
  static Color hexToColor(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  static const Color background = Color(0xFFF7FBFF);
  static const Color primary = Color(0xFF57FE09);
  static Color scaffold = const Color(0xFFFDF8EF);
  static const Color grisBorder = Color(0xFFD8D8D8);
  static Color grey = Colors.blueGrey.shade700.withOpacity(0.85);
}

// class AppTheme {
//   static ThemeData light() {
//     return ThemeData(
//       primaryColor: AppColors.primaryBlue,
//       scaffoldBackgroundColor: AppColors.background,
//       appBarTheme: const AppBarTheme(
//         foregroundColor: Colors.white,
//         backgroundColor: AppColors.primaryBlue,
//         centerTitle: true,
//       ),
//       elevatedButtonTheme: ElevatedButtonThemeData(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: AppColors.primaryBlue,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//         ),
//       ),
//       textTheme: const TextTheme(
//         displaySmall: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
//         titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
//         titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//         bodyLarge: TextStyle(fontSize: 16),
//         bodyMedium: TextStyle(fontSize: 14),
//         labelLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//       ),
//       iconTheme: const IconThemeData(size: 28),
//       colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryBlue),
//     );
//   }
// }
