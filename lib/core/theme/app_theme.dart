import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_dimens.dart';
import 'app_typography.dart';

class AppTheme {
  // Shared Component Themes derived from extensions and dimensions
  static ElevatedButtonThemeData _buildElevatedButtonTheme(AppDimens dimens) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusMedium),
        ),
      ),
    );
  }

  static CardThemeData _buildCardTheme(AppDimens dimens) {
    return CardThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.radiusMedium),
      ),
    );
  }

  static InputDecorationTheme _buildInputDecorationTheme(AppDimens dimens) {
    return InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimens.radiusMedium),
      ),
    );
  }

  static final lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColorsExtension.light.brandPrimary,
      brightness: Brightness.light,
      primary: AppColorsExtension.light.brandPrimary,
      secondary: AppColorsExtension.light.brandSecondary,
      surface: AppColorsExtension.light.backgroundSurface,
      onSurface: AppColorsExtension.light.textPrimary,
      onSurfaceVariant: AppColorsExtension.light.textSecondary,
    ),
    textTheme: TextTheme(
      displayLarge: AppTypographyExtension.light.headerLarge,
      headlineMedium: AppTypographyExtension.light.headerMedium,
      titleLarge: AppTypographyExtension.light.titleLarge,
      titleSmall: AppTypographyExtension.light.titleMedium,
      bodyMedium: AppTypographyExtension.light.bodyRegular,
      labelMedium: AppTypographyExtension.light.caption,
      labelSmall: AppTypographyExtension.light.labelMicro,
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColorsExtension.light.backgroundSurface,
      foregroundColor: AppColorsExtension.light.textPrimary,
      elevation: 0,
    ),
    elevatedButtonTheme: _buildElevatedButtonTheme(AppDimens()),
    cardTheme: _buildCardTheme(AppDimens()),
    inputDecorationTheme: _buildInputDecorationTheme(AppDimens()),
    extensions: [AppColorsExtension.light, AppTypographyExtension.light],
  );

  static final darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColorsExtension.dark.brandPrimary,
      brightness: Brightness.dark,
      primary: AppColorsExtension.dark.brandPrimary,
      secondary: AppColorsExtension.dark.brandSecondary,
      surface: AppColorsExtension.dark.backgroundSurface,
      onSurface: AppColorsExtension.dark.textPrimary,
      onSurfaceVariant: AppColorsExtension.dark.textSecondary,
    ),
    textTheme: TextTheme(
      displayLarge: AppTypographyExtension.dark.headerLarge,
      headlineMedium: AppTypographyExtension.dark.headerMedium,
      titleLarge: AppTypographyExtension.dark.titleLarge,
      titleSmall: AppTypographyExtension.dark.titleMedium,
      bodyMedium: AppTypographyExtension.dark.bodyRegular,
      labelMedium: AppTypographyExtension.dark.caption,
      labelSmall: AppTypographyExtension.dark.labelMicro,
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColorsExtension.dark.backgroundSurface,
      foregroundColor: AppColorsExtension.dark.textPrimary,
      elevation: 0,
    ),
    elevatedButtonTheme: _buildElevatedButtonTheme(AppDimens()),
    cardTheme: _buildCardTheme(AppDimens()),
    inputDecorationTheme: _buildInputDecorationTheme(AppDimens()),
    extensions: [AppColorsExtension.dark, AppTypographyExtension.dark],
  );

  static final customTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColorsExtension.customTheme.brandPrimary,
      brightness: Brightness.dark, // The custom theme is dark-based
      primary: AppColorsExtension.customTheme.brandPrimary,
      secondary: AppColorsExtension.customTheme.brandSecondary,
      surface: AppColorsExtension.customTheme.backgroundSurface,
      onSurface: AppColorsExtension.customTheme.textPrimary,
      onSurfaceVariant: AppColorsExtension.customTheme.textSecondary,
    ),
    textTheme: TextTheme(
      displayLarge: AppTypographyExtension.dark.headerLarge,
      headlineMedium: AppTypographyExtension.dark.headerMedium,
      titleLarge: AppTypographyExtension.dark.titleLarge,
      titleSmall: AppTypographyExtension.dark.titleMedium,
      bodyMedium: AppTypographyExtension.dark.bodyRegular,
      labelMedium: AppTypographyExtension.dark.caption,
      labelSmall: AppTypographyExtension.dark.labelMicro,
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColorsExtension.customTheme.backgroundSurface,
      foregroundColor: AppColorsExtension.customTheme.textPrimary,
      elevation: 0,
    ),
    elevatedButtonTheme: _buildElevatedButtonTheme(AppDimens()),
    cardTheme: _buildCardTheme(AppDimens()),
    inputDecorationTheme: _buildInputDecorationTheme(AppDimens()),
    // We inject the custom colors, but re-use the dark typography metrics
    extensions: [AppColorsExtension.customTheme, AppTypographyExtension.dark],
  );
}
