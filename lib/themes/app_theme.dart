import 'package:flutter/material.dart';
import 'app_colors.dart';
// import 'app_text_styles.dart';

class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      // Color Scheme
      colorScheme: ColorScheme(
        brightness: Brightness.light,
        primary: AppColors.primary,
        onPrimary: AppColors.onprimary,
        secondary: AppColors.secondary,
        onSecondary: AppColors.onsecondary,
        error: AppColors.error,
        onError: AppColors.regular,
        surface: AppColors.background,
        onSurface: AppColors.regular,
      ),

      // Primary Swatch (for backward compatibility)
      primarySwatch: Colors.grey,
      primaryColor: AppColors.primary,

      // Background Colors
      scaffoldBackgroundColor: AppColors.background,
    );
  }
}
