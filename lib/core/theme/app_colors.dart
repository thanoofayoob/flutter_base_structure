import 'package:flutter/material.dart';

class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  // Brand
  final Color brandPrimary;
  final Color brandSecondary;

  // Backgrounds
  final Color backgroundMain;
  final Color backgroundSurface;
  final Color backgroundAlt;

  // Text
  final Color textPrimary;
  final Color textSecondary;
  final Color textHint;

  // Semantic / Status
  final Color successMain;
  final Color errorMain;
  final Color errorBackground;
  final Color warningMain;
  final Color warningBackground;

  // Dividers & Borders
  final Color borderLight;

  const AppColorsExtension({
    required this.brandPrimary,
    required this.brandSecondary,
    required this.backgroundMain,
    required this.backgroundSurface,
    required this.backgroundAlt,
    required this.textPrimary,
    required this.textSecondary,
    required this.textHint,
    required this.successMain,
    required this.errorMain,
    required this.errorBackground,
    required this.warningMain,
    required this.warningBackground,
    required this.borderLight,
  });

  // Light Mode Configuration
  static const AppColorsExtension light = AppColorsExtension(
    brandPrimary: Color(0xFF10B981), // green500
    brandSecondary: Color(0xFF34D399), // green400
    backgroundMain: Color(0xFFF9F9F9), // gray50
    backgroundSurface: Color(0xFFFFFFFF), // white
    backgroundAlt: Color(0xFFF3F4F6), // gray100
    textPrimary: Color(0xFF1F2937), // gray800
    textSecondary: Color(0xFF6B7280), // gray500
    textHint: Color(0xFF9CA3AF), // gray400
    successMain: Color(0xFF10B981), // green500
    errorMain: Color(0xFFB91C1C), // red700
    errorBackground: Color(0xFFFEE2E2), // red100
    warningMain: Color(0xFFC2410C), // orange700
    warningBackground: Color(0xFFFFEDD5), // orange100
    borderLight: Color(0xFFE5E7EB), // gray200
  );

  // Dark Mode Configuration
  static const AppColorsExtension dark = AppColorsExtension(
    brandPrimary: Color(0xFF10B981),
    brandSecondary: Color(0xFF34D399),
    backgroundMain: Color(0xFF121212), // black
    backgroundSurface: Color(0xFF1E1E1E), // darkSurface
    backgroundAlt: Color(0xFF2D2D2D), // slightly lighter dark
    textPrimary: Color(0xFFF9FAFB), // gray50 (inverted logic)
    textSecondary: Color(0xFF9CA3AF), // gray400 (inverted logic)
    textHint: Color(0xFF4B5563), // gray600 (inverted logic)
    successMain: Color(0xFF34D399), // green400 (brighter for dark mode)
    errorMain: Color(0xFFF87171), // red400 (brighter for dark mode)
    errorBackground: Color(0xFF7F1D1D), // red900 (darker for dark mode)
    warningMain: Color(0xFFFB923C), // orange400 (brighter for dark mode)
    warningBackground: Color(0xFF7C2D12), // orange900 (darker for dark mode)
    borderLight: Color(0xFF374151), // gray700
  );

  // Custom Theme Configuration (Ocean/Purple Aesthetic)
  static const AppColorsExtension customTheme = AppColorsExtension(
    brandPrimary: Color(0xFF6366F1), // Indigo 500
    brandSecondary: Color(0xFF818CF8), // Indigo 400
    backgroundMain: Color(0xFF0F172A), // Slate 900
    backgroundSurface: Color(0xFF1E293B), // Slate 800
    backgroundAlt: Color(0xFF334155), // Slate 700
    textPrimary: Color(0xFFF8FAFC), // Slate 50
    textSecondary: Color(0xFF94A3B8), // Slate 400
    textHint: Color(0xFF64748B), // Slate 500
    successMain: Color(0xFF10B981), // Emerald 500
    errorMain: Color(0xFFEF4444), // Red 500
    errorBackground: Color(0xFF450A0A), // Red 950
    warningMain: Color(0xFFF59E0B), // Amber 500
    warningBackground: Color(0xFF451A03), // Amber 950
    borderLight: Color(0xFF475569), // Slate 600
  );

  @override
  ThemeExtension<AppColorsExtension> copyWith({
    Color? brandPrimary,
    Color? brandSecondary,
    Color? backgroundMain,
    Color? backgroundSurface,
    Color? backgroundAlt,
    Color? textPrimary,
    Color? textSecondary,
    Color? textHint,
    Color? successMain,
    Color? errorMain,
    Color? errorBackground,
    Color? warningMain,
    Color? warningBackground,
    Color? borderLight,
  }) {
    return AppColorsExtension(
      brandPrimary: brandPrimary ?? this.brandPrimary,
      brandSecondary: brandSecondary ?? this.brandSecondary,
      backgroundMain: backgroundMain ?? this.backgroundMain,
      backgroundSurface: backgroundSurface ?? this.backgroundSurface,
      backgroundAlt: backgroundAlt ?? this.backgroundAlt,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textHint: textHint ?? this.textHint,
      successMain: successMain ?? this.successMain,
      errorMain: errorMain ?? this.errorMain,
      errorBackground: errorBackground ?? this.errorBackground,
      warningMain: warningMain ?? this.warningMain,
      warningBackground: warningBackground ?? this.warningBackground,
      borderLight: borderLight ?? this.borderLight,
    );
  }

  @override
  ThemeExtension<AppColorsExtension> lerp(
    covariant ThemeExtension<AppColorsExtension>? other,
    double t,
  ) {
    if (other is! AppColorsExtension) return this;
    return AppColorsExtension(
      brandPrimary: Color.lerp(brandPrimary, other.brandPrimary, t)!,
      brandSecondary: Color.lerp(brandSecondary, other.brandSecondary, t)!,
      backgroundMain: Color.lerp(backgroundMain, other.backgroundMain, t)!,
      backgroundSurface: Color.lerp(
        backgroundSurface,
        other.backgroundSurface,
        t,
      )!,
      backgroundAlt: Color.lerp(backgroundAlt, other.backgroundAlt, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textHint: Color.lerp(textHint, other.textHint, t)!,
      successMain: Color.lerp(successMain, other.successMain, t)!,
      errorMain: Color.lerp(errorMain, other.errorMain, t)!,
      errorBackground: Color.lerp(errorBackground, other.errorBackground, t)!,
      warningMain: Color.lerp(warningMain, other.warningMain, t)!,
      warningBackground: Color.lerp(
        warningBackground,
        other.warningBackground,
        t,
      )!,
      borderLight: Color.lerp(borderLight, other.borderLight, t)!,
    );
  }
}
