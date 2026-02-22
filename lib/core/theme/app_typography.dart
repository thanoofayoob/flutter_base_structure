import 'package:flutter/material.dart';

class AppTypographyExtension extends ThemeExtension<AppTypographyExtension> {
  // Headers (e.g., AppBars, Page Titles)
  final TextStyle headerLarge; // e.g., Size 30, Bold
  final TextStyle headerMedium; // e.g., Size 24, Bold

  // Titles (e.g., Card headers, list items)
  final TextStyle titleLarge; // e.g., Size 20, Bold
  final TextStyle titleMedium; // e.g., Size 16, SemiBold

  // Body (e.g., standard reading text)
  final TextStyle bodyLarge; // e.g., Size 16, Regular
  final TextStyle bodyRegular; // e.g., Size 14, Regular

  // Auxiliary (e.g., timestamps, small labels, micro text)
  final TextStyle caption; // e.g., Size 12, Medium
  final TextStyle labelMicro; // e.g., Size 10, Bold

  const AppTypographyExtension({
    required this.headerLarge,
    required this.headerMedium,
    required this.titleLarge,
    required this.titleMedium,
    required this.bodyLarge,
    required this.bodyRegular,
    required this.caption,
    required this.labelMicro,
  });

  // Light Mode Configuration
  static AppTypographyExtension get light {
    const base = TextStyle(
      fontFamily: 'Inter',
      color: Color(0xFF1F2937),
    ); // textDark default

    return AppTypographyExtension(
      headerLarge: base.copyWith(fontSize: 30, fontWeight: FontWeight.bold),
      headerMedium: base.copyWith(fontSize: 24, fontWeight: FontWeight.bold),
      titleLarge: base.copyWith(fontSize: 20, fontWeight: FontWeight.bold),
      titleMedium: base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ), // Semi-bold
      bodyLarge: base.copyWith(fontSize: 16, fontWeight: FontWeight.normal),
      bodyRegular: base.copyWith(fontSize: 14, fontWeight: FontWeight.normal),
      caption: base.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ), // Medium
      labelMicro: base.copyWith(fontSize: 10, fontWeight: FontWeight.bold),
    );
  }

  // Dark Mode Configuration
  static AppTypographyExtension get dark {
    const base = TextStyle(
      fontFamily: 'Inter',
      color: Color(0xFFF9FAFB),
    ); // gray50 default

    return AppTypographyExtension(
      headerLarge: base.copyWith(fontSize: 30, fontWeight: FontWeight.bold),
      headerMedium: base.copyWith(fontSize: 24, fontWeight: FontWeight.bold),
      titleLarge: base.copyWith(fontSize: 20, fontWeight: FontWeight.bold),
      titleMedium: base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ), // Semi-bold
      bodyLarge: base.copyWith(fontSize: 16, fontWeight: FontWeight.normal),
      bodyRegular: base.copyWith(fontSize: 14, fontWeight: FontWeight.normal),
      caption: base.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ), // Medium
      labelMicro: base.copyWith(fontSize: 10, fontWeight: FontWeight.bold),
    );
  }

  @override
  ThemeExtension<AppTypographyExtension> copyWith({
    TextStyle? headerLarge,
    TextStyle? headerMedium,
    TextStyle? titleLarge,
    TextStyle? titleMedium,
    TextStyle? bodyLarge,
    TextStyle? bodyRegular,
    TextStyle? caption,
    TextStyle? labelMicro,
  }) {
    return AppTypographyExtension(
      headerLarge: headerLarge ?? this.headerLarge,
      headerMedium: headerMedium ?? this.headerMedium,
      titleLarge: titleLarge ?? this.titleLarge,
      titleMedium: titleMedium ?? this.titleMedium,
      bodyLarge: bodyLarge ?? this.bodyLarge,
      bodyRegular: bodyRegular ?? this.bodyRegular,
      caption: caption ?? this.caption,
      labelMicro: labelMicro ?? this.labelMicro,
    );
  }

  @override
  ThemeExtension<AppTypographyExtension> lerp(
    covariant ThemeExtension<AppTypographyExtension>? other,
    double t,
  ) {
    if (other is! AppTypographyExtension) return this;
    return AppTypographyExtension(
      headerLarge: TextStyle.lerp(headerLarge, other.headerLarge, t)!,
      headerMedium: TextStyle.lerp(headerMedium, other.headerMedium, t)!,
      titleLarge: TextStyle.lerp(titleLarge, other.titleLarge, t)!,
      titleMedium: TextStyle.lerp(titleMedium, other.titleMedium, t)!,
      bodyLarge: TextStyle.lerp(bodyLarge, other.bodyLarge, t)!,
      bodyRegular: TextStyle.lerp(bodyRegular, other.bodyRegular, t)!,
      caption: TextStyle.lerp(caption, other.caption, t)!,
      labelMicro: TextStyle.lerp(labelMicro, other.labelMicro, t)!,
    );
  }
}
