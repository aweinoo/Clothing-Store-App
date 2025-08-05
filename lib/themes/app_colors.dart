import 'package:flutter/material.dart';

class AppColors {
  // Colors used in app

  // Background Colors
  static const Color background = Color(0xFFFFFFFF);

  // Text Colors
  static const Color primary = Color(0xFF000000);
  static final Color onprimary = Color(0xFF000000).withValues(alpha: 0.5);
  static final Color secondary = Color(0xFF000000).withValues(alpha: 0.44);
  static final Color onsecondary = Color(0xFF000000).withValues(alpha: 0.1);
  static final Color tertiary = Color(0xFF000000).withValues(alpha: 0.66);

  // Button Colors
  static const Color fillbutton = Color(0xFFD9D9D9);
  static const Color textbutton = Color(0xFF5E5E5E);
  static const Color borderbutton = Color(0xFFA3A3A3);
  static const Color iconbutton = Color(0xFF1E1E1E);
  static Color addbutton = Color(0xFFDCDCDC).withValues(alpha: 0.7);

  // Utility Colors
  static const Color info = Color(0xFF000E8A);
  static const Color error = Color.fromARGB(255, 216, 39, 29);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color regular = Color(0xFFFFFFFF);
  static const Color light = Color(0xFFDFDFDF);

  // Transparent Colors
  static const Color transparent = Colors.transparent;
}
