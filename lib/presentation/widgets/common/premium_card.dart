import 'package:flutter/material.dart';
import 'package:terroir_vine/config/themes/app_colors.dart';
import 'package:terroir_vine/presentation/widgets/common/frosted_glass_container.dart';

/// A sophisticated card design that follows our premium wine-themed aesthetics
class PremiumCard extends StatelessWidget {
  final Widget child;
  final double elevation;
  final EdgeInsets padding;
  final double borderRadius;
  final VoidCallback? onTap;
  final bool useFrostedGlass;

  const PremiumCard({
    super.key,
    required this.child,
    this.elevation = 4.0,
    this.padding = const EdgeInsets.all(16.0),
    this.borderRadius = 12.0,
    this.onTap,
    this.useFrostedGlass = true,
  });

  @override
  Widget build(BuildContext context) {
    final cardChild = Container(
      padding: padding,
      child: child,
    );

    final card = useFrostedGlass
        ? FrostedGlassContainer(
            borderRadius: borderRadius,
            padding: EdgeInsets.zero,
            child: cardChild,
          )
        : Container(
            decoration: BoxDecoration(
              color: AppColors.pureWhite,
              borderRadius: BorderRadius.circular(borderRadius),
              boxShadow: [
                BoxShadow(
                  color: AppColors.withValues(
                    color: AppColors.darkText,
                    alpha: 0.1,
                  ),
                  offset: const Offset(0, 4),
                  blurRadius: 20,
                ),
              ],
            ),
            child: cardChild,
          );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(borderRadius),
        child: card,
      ),
    );
  }
}
