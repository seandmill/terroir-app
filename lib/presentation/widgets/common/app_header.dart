import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../config/themes/app_colors.dart';
import '../../../config/themes/app_typography.dart';
import 'frosted_glass_container.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool centerTitle;
  final double height;
  final bool useSliverAppBar;

  const AppHeader({
    super.key,
    required this.title,
    this.actions,
    this.centerTitle = true,
    this.height = 56,
    this.useSliverAppBar = false,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  Widget _buildAppBar() {
    final appBar = AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: Text(
        title,
        style: AppTypography.heading3.copyWith(
          color: AppColors.pureWhite,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: centerTitle,
      flexibleSpace: ClipRect(
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.sophisticatedBurgundy,
          ),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              color: Colors.transparent,
            ),
          ),
        ),
      ),
      actions: actions,
    );

    if (!useSliverAppBar) {
      return appBar;
    }

    return SliverAppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: Text(
        title,
        style: AppTypography.heading3.copyWith(
          color: AppColors.pureWhite,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: centerTitle,
      flexibleSpace: ClipRect(
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.sophisticatedBurgundy,
          ),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              color: Colors.transparent,
            ),
          ),
        ),
      ),
      actions: actions,
      pinned: true,
      floating: false,
      expandedHeight: height,
    );
  }

  @override
  Widget build(BuildContext context) => _buildAppBar();
} 