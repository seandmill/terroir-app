import 'package:flutter/material.dart';

/// Animation durations and curves for the Terroir app
class AppAnimations {
  // Standard durations
  static const Duration pageTransition = Duration(milliseconds: 400);
  static const Duration buttonPress = Duration(milliseconds: 200);
  static const Duration focusTransition = Duration(milliseconds: 250);
  static const Duration contentAppear = Duration(milliseconds: 600);
  static const Duration quickTransition = Duration(milliseconds: 150);
  static const Duration mapTransition = Duration(milliseconds: 400);
  static const Duration listToggle = Duration(milliseconds: 300);
  static const Duration searchResults = Duration(milliseconds: 250);

  // Premium curves
  static const Curve premiumEasing = Curves.easeOutCubic;
  static const Curve buttonEasing = Curves.easeInOut;
  static const Curve contentEasing = Curves.easeOutQuint;
  static const Curve mapEasing = Curves.easeOutCubic;

  /// Creates a staggered animation delay based on index
  static Duration staggered(int index, {Duration baseDelay = const Duration(milliseconds: 50)}) {
    return Duration(milliseconds: baseDelay.inMilliseconds * index);
  }

  /// Page route builder with premium transitions
  static PageRouteBuilder premiumPageRoute({
    required Widget page,
    bool maintainState = true,
  }) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      maintainState: maintainState,
      transitionDuration: pageTransition,
      reverseTransitionDuration: pageTransition,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final fadeAnimation = CurvedAnimation(
          parent: animation,
          curve: premiumEasing,
        );

        return FadeTransition(
          opacity: fadeAnimation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.05, 0),
              end: Offset.zero,
            ).animate(fadeAnimation),
            child: child,
          ),
        );
      },
    );
  }

  /// Creates a wine-swirl loading animation
  static Widget wineSwirl({double size = 40.0, Color? color}) {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 1500),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        return Transform.rotate(
          angle: value * 4 * 3.14159,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: color ?? Theme.of(context).primaryColor,
                width: 2,
              ),
              gradient: SweepGradient(
                colors: [
                  color?.withValues(alpha: 0.0) ?? Colors.transparent,
                  color?.withValues(alpha: 1.0) ?? Theme.of(context).primaryColor,
                ],
                stops: [value, value + 0.5],
              ),
            ),
          ),
        );
      },
    );
  }
}
