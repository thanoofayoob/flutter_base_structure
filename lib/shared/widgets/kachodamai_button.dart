import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/theme_extension.dart';
import 'package:flutter_application_1/core/theme/app_dimens.dart';

enum KachodamAIButtonVariant { primary, secondary, outline, text }

class KachodamAIButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final KachodamAIButtonVariant variant;
  final bool isLoading;
  final IconData? icon;

  const KachodamAIButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = KachodamAIButtonVariant.primary,
    this.isLoading = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;

    // Base Style Properties
    final BorderRadius borderRadius = BorderRadius.circular(
      AppDimens.radiusMedium,
    );
    final EdgeInsets padding = const EdgeInsets.symmetric(
      horizontal: AppDimens.space24,
      vertical: AppDimens.space16,
    );

    // Dynamic Foreground/Background Colors based on Variant
    Color backgroundColor;
    Color foregroundColor;
    BorderSide borderSide = BorderSide.none;

    switch (variant) {
      case KachodamAIButtonVariant.primary:
        backgroundColor = colors.brandPrimary;
        foregroundColor = colors.backgroundSurface; // Usually white
        break;
      case KachodamAIButtonVariant.secondary:
        backgroundColor = colors.brandSecondary;
        foregroundColor = colors.textPrimary;
        break;
      case KachodamAIButtonVariant.outline:
        backgroundColor = Colors.transparent;
        foregroundColor = colors.brandPrimary;
        borderSide = BorderSide(color: colors.brandPrimary, width: 2.0);
        break;
      case KachodamAIButtonVariant.text:
        backgroundColor = Colors.transparent;
        foregroundColor = colors.textSecondary;
        break;
    }

    // Handle Disabled State
    if (onPressed == null && !isLoading) {
      backgroundColor = colors.backgroundAlt;
      foregroundColor = colors.textHint;
      if (variant == KachodamAIButtonVariant.outline) {
        borderSide = BorderSide(color: colors.textHint, width: 2.0);
        backgroundColor = Colors.transparent;
      }
    }

    final buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      elevation:
          variant == KachodamAIButtonVariant.primary ||
              variant == KachodamAIButtonVariant.secondary
          ? 2
          : 0,
      shadowColor: colors.brandPrimary.withValues(alpha: 0.3),
      padding: padding,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius,
        side: borderSide,
      ),
      textStyle: typography.titleMedium,
    );

    final Widget content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading) ...[
          SizedBox(
            width: AppDimens.iconMedium,
            height: AppDimens.iconMedium,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(foregroundColor),
            ),
          ),
          const SizedBox(width: AppDimens.space8),
        ] else if (icon != null) ...[
          Icon(icon, size: AppDimens.iconMedium),
          const SizedBox(width: AppDimens.space8),
        ],
        Text(label),
      ],
    );

    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: buttonStyle,
      child: content,
    );
  }
}
