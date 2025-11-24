import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:terroir_vine/config/themes/app_colors.dart';

/// A sophisticated container with frosted glass effect, following our premium design
class FrostedGlassContainer extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final EdgeInsets padding;
  final double blurAmount;
  final Color? backgroundColor;
  final Border? border;

  const FrostedGlassContainer({
    super.key,
    required this.child,
    this.borderRadius = 12.0,
    this.padding = const EdgeInsets.all(16.0),
    this.blurAmount = 10.0,
    this.backgroundColor,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: blurAmount,
          sigmaY: blurAmount,
        ),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: backgroundColor ?? 
                AppColors.withValues(color: AppColors.pureWhite, alpha: 0.15),
            borderRadius: BorderRadius.circular(borderRadius),
            border: border ?? Border.all(
              color: AppColors.withValues(
                color: AppColors.pureWhite,
                alpha: 0.2,
              ),
              width: 1.5,
            ),
            gradient: AppColors.frostedGlassGradient,
          ),
          child: child,
        ),
      ),
    );
  }
}
