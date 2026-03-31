// lib/core/theme/app_text_styles.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  static TextStyle get heading1 => GoogleFonts.poppins(
    fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textDark,
  );
  static TextStyle get heading2 => GoogleFonts.poppins(
    fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textDark,
  );
  static TextStyle get bodyLarge => GoogleFonts.inter(
    fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textDark,
  );
  static TextStyle get bodyMedium => GoogleFonts.inter(
    fontSize: 14, fontWeight: FontWeight.normal, color: AppColors.textLight,
  );

  static get caption => null;
}