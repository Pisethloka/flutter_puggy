import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notebook/theme/app_colors.dart';

class AppTheme {
  AppTheme._();

  // Used For Sign in, Your Notebook, Settings, Search
  static final h1 = GoogleFonts.plusJakartaSans(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 34 / 28,
    letterSpacing: -0.4,
    color: AppColors.ink,
  );
  static final editorTitle = GoogleFonts.plusJakartaSans(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 30 / 24,
    letterSpacing: -0.3,
    color: AppColors.ink,
  );
  static final noteTitle = GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 22 / 16,
    color: AppColors.ink,
  );
  static final body = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 23 / 15,
    color: AppColors.ink,
  );
  static final buttonLinks = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 20 / 14,
    letterSpacing: 0.1,
  );
  static final subtitle = GoogleFonts.inter(
    fontSize: 14,
    height: 20 / 13,
    fontWeight: FontWeight.w500,
    color: AppColors.muted,
  );
  static final label = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 16 / 12,
    letterSpacing: 0.2,
    color: AppColors.muted,
  );

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    colorSchemeSeed: AppColors.crimson,
    fontFamily: GoogleFonts.inter().fontFamily,
  );
}
