import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:terroir_vine/config/themes/app_colors.dart';
import 'package:terroir_vine/config/themes/app_typography.dart';
import 'package:terroir_vine/config/themes/app_animations.dart';
import 'package:terroir_vine/presentation/widgets/common/frosted_glass_container.dart';
import 'package:terroir_vine/presentation/widgets/common/premium_card.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/rendering.dart';

import '../../../config/routes/app_router.dart';
import '../../../main.dart';
import '../../../services/preferences_service.dart';
import '../../widgets/common/app_header.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppAnimations.contentAppear,
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: AppAnimations.contentEasing,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(_fadeAnimation);

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // Sample user data - in a real app, this would come from a repository
  final Map<String, dynamic> _userData = {
    'name': 'Jane Doe',
    'email': 'jane.doe@example.com',
    'location': 'San Francisco, CA',
    'bio':
        'Wine enthusiast with a passion for Burgundy. WSET Level 3 certified.',
    'profileImage': null, // URL would go here
    'favoriteVineyards': 5,
    'favoriteProducers': 3,
    'favoriteWines': 12,
    'reviews': 8,
    'notes': 15,
    'joinDate': DateTime(2023, 6, 15),
  };

  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          AppHeader(
            title: 'My Profile',
            useSliverAppBar: true,
          ).build(context) as SliverAppBar,
        ],
        body: Stack(
          children: [
            // Background gradient moved here
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.withValues(
                        color: AppColors.burgundyRed, alpha: 0.2),
                    AppColors.withValues(
                        color: AppColors.burgundyRed, alpha: 0.05),
                  ],
                  stops: const [0.0, 0.8],
                ),
              ),
            ),
            _isLoading
              ? Center(
                  child: AppAnimations.wineSwirl(
                    color: AppColors.burgundyRed,
                    size: 48,
                  ),
                )
              : FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 32, 16, 16),
                      child: Column(
                        children: [
                          _buildProfileHeader(),
                          const SizedBox(height: 24),
                          _buildStatistics(),
                          const SizedBox(height: 24),
                          _buildActivitySection(),
                          const SizedBox(height: 24),
                          _buildPreferencesSection(),
                          const SizedBox(height: 32),
                          _buildLogoutButton(),
                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return PremiumCard(
      useFrostedGlass: true,
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          // Profile image
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.goldenGrape,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.withValues(
                    color: AppColors.burgundyRed,
                    alpha: 0.2,
                  ),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 40,
              backgroundColor: AppColors.withValues(
                color: AppColors.burgundyRed,
                alpha: 0.1,
              ),
              backgroundImage: _userData['profileImage'] != null
                  ? NetworkImage(_userData['profileImage'])
                  : null,
              child: _userData['profileImage'] == null
                  ? Text(
                      _getInitials(_userData['name']),
                      style: AppTypography.heading3.copyWith(
                        color: AppColors.pureWhite,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 16),

          // Name
          Text(
            _userData['name'],
            style: AppTypography.heading3.copyWith(
              color: AppColors.pureWhite,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 6),

          // Email
          Text(
            _userData['email'],
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.pureWhite,
              letterSpacing: 0.25,
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 6),

          // Location
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 16,
                color: AppColors.pureWhite,
              ),
              const SizedBox(width: 4),
              Text(
                _userData['location'],
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.pureWhite,
                  letterSpacing: 0.25,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Bio
          Text(
            _userData['bio'],
            textAlign: TextAlign.center,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.pureWhite,
              fontWeight: FontWeight.w300,
              letterSpacing: 0.25,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),

          // Edit profile button
          Container(
            margin: const EdgeInsets.only(top: 8),
            child: TextButton.icon(
              icon: Icon(
                Icons.edit_outlined,
                color: AppColors.goldenGrape,
                size: 18,
              ),
              label: Text(
                'Edit Profile',
                style: AppTypography.button.copyWith(
                  color: AppColors.goldenGrape,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
              ),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
              ),
              onPressed: () {
                // Navigate to edit profile
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatistics() {
    return PremiumCard(
      useFrostedGlass: true,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Collection',
            style: AppTypography.heading3.copyWith(
              color: AppColors.pureWhite,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem(
                Icons.landscape_outlined,
                _userData['favoriteVineyards'].toString(),
                'Vineyards',
              ),
              _buildStatItem(
                Icons.business_outlined,
                _userData['favoriteProducers'].toString(),
                'Producers',
              ),
              _buildStatItem(
                Icons.wine_bar_outlined,
                _userData['favoriteWines'].toString(),
                'Wines',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String count, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.withValues(
                color: AppColors.burgundyRed,
                alpha: 0.1,
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 32,
              color: AppColors.goldenGrape,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            count,
            style: AppTypography.heading3.copyWith(
              color: AppColors.pureWhite,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.25,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.pureWhite,
              fontWeight: FontWeight.w300,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivitySection() {
    return PremiumCard(
      useFrostedGlass: true,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Activity',
            style: AppTypography.heading3.copyWith(
              color: AppColors.pureWhite,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 24),
          _buildActivityItem(
            Icons.rate_review_outlined,
            '${_userData['reviews']} Reviews',
            'You\'ve shared your thoughts on ${_userData['reviews']} wines',
          ),
          Divider(
            color: AppColors.withValues(
              color: AppColors.pureWhite,
              alpha: 0.2,
            ),
            height: 32,
          ),
          _buildActivityItem(
            Icons.note_outlined,
            '${_userData['notes']} Tasting Notes',
            'You\'ve recorded ${_userData['notes']} personal tasting experiences',
          ),
          Divider(
            color: AppColors.withValues(
              color: AppColors.pureWhite,
              alpha: 0.2,
            ),
            height: 32,
          ),
          _buildActivityItem(
            Icons.calendar_today_outlined,
            'Member since ${_formatDate(_userData['joinDate'])}',
            'Thanks for being part of our community!',
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.withValues(
                color: AppColors.burgundyRed,
                alpha: 0.1,
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 24,
              color: AppColors.goldenGrape,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.bodyLarge.copyWith(
                    color: AppColors.pureWhite,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.25,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.pureWhite,
                    fontWeight: FontWeight.w300,
                    letterSpacing: 0.25,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreferencesSection() {
    return PremiumCard(
      useFrostedGlass: true,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Preferences',
            style: AppTypography.heading3.copyWith(
              color: AppColors.pureWhite,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 16),
          _buildPreferenceItem(
            'Favorite Regions',
            ['Côte de Nuits', 'Côte de Beaune', 'Chablis'],
          ),
          Divider(
            color: AppColors.withValues(
              color: AppColors.pureWhite,
              alpha: 0.2,
            ),
          ),
          _buildPreferenceItem(
            'Favorite Grape Varieties',
            ['Pinot Noir', 'Chardonnay'],
          ),
          Divider(
            color: AppColors.withValues(
              color: AppColors.pureWhite,
              alpha: 0.2,
            ),
          ),
          _buildPreferenceItem(
            'Preferred Wine Styles',
            ['Red', 'White', 'Grand Cru'],
          ),
          const SizedBox(height: 16),
          // Edit preferences button
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 8),
              child: TextButton.icon(
                icon: Icon(
                  Icons.edit_outlined,
                  color: AppColors.goldenGrape,
                  size: 18,
                ),
                label: Text(
                  'Edit Preferences',
                  style: AppTypography.button.copyWith(
                    color: AppColors.goldenGrape,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                  ),
                ),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                ),
                onPressed: () {
                  // Navigate to edit preferences
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreferenceItem(String title, List<String> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTypography.bodyLarge.copyWith(
              color: AppColors.pureWhite,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: items.map((item) => _buildPreferenceChip(item)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildPreferenceChip(String label) {
    return Chip(
      label: Text(
        label,
        style: AppTypography.bodySmall.copyWith(
          color: AppColors.pureWhite,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.25,
        ),
      ),
      backgroundColor: AppColors.withValues(
        color: AppColors.burgundyRed,
        alpha: 0.1,
      ),
      side: BorderSide(
        color: AppColors.withValues(
          color: AppColors.burgundyRed,
          alpha: 0.3,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _logout,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.burgundyRed,
          foregroundColor: AppColors.pureWhite,
          padding: const EdgeInsets.symmetric(vertical: 16),
          textStyle: AppTypography.button.copyWith(
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text('Sign Out'),
      ),
    );
  }

  Future<void> _logout() async {
    final bool shouldLogout = await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(
              'Log Out',
              style: AppTypography.heading3.copyWith(
                color: AppColors.darkText,
                fontSize: 20,
              ),
            ),
            content: Text(
              'Are you sure you want to log out?',
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.mediumText,
              ),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.mediumText,
                ),
                child: Text(
                  'Cancel',
                  style: AppTypography.button.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.burgundyRed,
                ),
                child: Text(
                  'Log Out',
                  style: AppTypography.button.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ) ??
        false;

    if (shouldLogout) {
      setState(() => _isLoading = true);
      try {
        await supabase.auth.signOut();

        // Navigate to login page after successful logout
        if (mounted) {
          context.go(AppRouter.login);
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error logging out: $e')),
        );
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  String _getInitials(String name) {
    List<String> nameParts = name.split(' ');
    String initials = '';
    if (nameParts.isNotEmpty) {
      initials += nameParts[0][0];
      if (nameParts.length > 1) {
        initials += nameParts[nameParts.length - 1][0];
      }
    }
    return initials.toUpperCase();
  }

  String _formatDate(DateTime date) {
    return '${date.month}/${date.day}/${date.year}';
  }
}
