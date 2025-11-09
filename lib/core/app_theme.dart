import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF00B8B8);
  static const Color accent  = Colors.pink;
  static const Color success = Color(0xFF00B8B8);
  static const Color warning = Colors.pink;
  static const Color danger  = Color(0xFFEF4444);

  static const Color bg         = Color(0xFFEFF7FF);
  static const Color textMute   = Color(0xFF6B7280);
  static const Color cardBorder = Color(0xFFE6F2FF);
  static const Color chipBG     = Color(0xFFE5F4FF);
  static const Color cardShadow = Color(0x144CC9F0); // شفافية للهالة
}

class AppTheme {
  static ThemeData get light {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.bg,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.primary,
        secondary: AppColors.accent,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.bg,
        elevation: 0,
        centerTitle: false,
        foregroundColor: Colors.black,
      ),
      textTheme: base.textTheme.apply(
        fontFamily: 'Roboto',
        bodyColor: Colors.black87,
        displayColor: Colors.black87,
      ),
    );
  }
}
