import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_typography.dart';

extension ThemeContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;

  // Custom Extensions Access
  AppColorsExtension get appColors => theme.extension<AppColorsExtension>()!;
  AppTypographyExtension get appTypography =>
      theme.extension<AppTypographyExtension>()!;
}
