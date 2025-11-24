import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../config/routes/app_router.dart';
import '../../config/themes/app_theme.dart';
import '../../services/preferences_service.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  int _currentPage = 0;
  
  // Placeholder images until real vineyard images are added
  // These should be replaced with high-quality Burgundy vineyard photos
  final List<OnboardingItem> _onboardingItems = [
    OnboardingItem(
      title: 'Explore Burgundy\'s Vineyards',
      description:
          'Journey through the storied landscapes of Burgundy, where centuries of winemaking tradition meet unparalleled terroir.',
      image: 'https://images.unsplash.com/photo-1506377247377-2a5b3b417ebb?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80',
      subtitle: 'Côte de Nuits · Côte de Beaune · Côte Chalonnaise',
    ),
    OnboardingItem(
      title: 'Discover the Essence of Terroir',
      description:
          'Uncover the subtle interplay of soil, climate, and tradition that creates the world\'s most sought-after wines.',
      image: 'https://images.unsplash.com/photo-1507934841268-9d3cc3a4907b?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80',
      subtitle: 'Limestone · Clay · Marl · Exposition',
    ),
    OnboardingItem(
      title: 'Curate Your Wine Journey',
      description:
          'Build your personal collection, record tasting notes, and connect with fellow connoisseurs in an exclusive community.',
      image: 'https://images.unsplash.com/photo-1516594915697-87eb3b1c14ea?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80',
      subtitle: 'Tastings · Favorites · Vineyard Visits',
    ),
  ];
  
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOut,
      ),
    );
    _animationController.forward();
    
    // Set system UI overlay style for a more immersive experience
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light,
    ));
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    // Reset system UI when leaving this page
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    super.dispose();
  }

  void _onPageChanged(int page) {
    // Reset animation for the new page
    _animationController.reset();
    
    setState(() {
      _currentPage = page;
    });
    
    // Start animation for the new page
    _animationController.forward();
    
    // Add haptic feedback for premium feel
    HapticFeedback.lightImpact();
  }

  void _navigateToLogin() async {
    final prefs = PreferencesService();
    if (!prefs.hasLoggedInBefore) {
      // First-time user, mark that they've seen onboarding
      await prefs.setHasCompletedOnboarding(true);
    }
    context.go(AppRouter.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // No background color as we'll use full-screen images
      body: Stack(
        children: [
          // Full-screen PageView for background images
          PageView.builder(
            controller: _pageController,
            itemCount: _onboardingItems.length,
            onPageChanged: _onPageChanged,
            itemBuilder: (context, index) {
              return _buildBackgroundImage(_onboardingItems[index]);
            },
          ),
          
          // Content overlay with SafeArea
          SafeArea(
            child: Column(
              children: [
                // App logo or branding at top (optional)
                Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Center(
                    child: Text(
                      'TERROIR',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 24,
                        fontWeight: FontWeight.w300,
                        letterSpacing: 8,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                
                // Expanded content area
                Expanded(
                  child: PageView.builder(
                    controller: _pageController, // Same controller for sync
                    itemCount: _onboardingItems.length,
                    onPageChanged: _onPageChanged,
                    itemBuilder: (context, index) {
                      return _buildOnboardingContent(_onboardingItems[index]);
                    },
                  ),
                ),
                
                // Bottom navigation elements
                Column(
                  children: [
                    _buildPageIndicator(),
                    _buildButtons(),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Background image with overlay gradient
  Widget _buildBackgroundImage(OnboardingItem item) {
    return Stack(
      children: [
        // Full-screen image
        Image.network(
          item.image,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
          // Add a color filter for a subtle wine tint
          color: AppTheme.primaryColor.withValues(alpha: 0.1),
          colorBlendMode: BlendMode.colorBurn,
          // Placeholder and error handling
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: AppTheme.primaryColor.withValues(alpha: 0.8),
              child: Center(
                child: Icon(Icons.image_not_supported, color: Colors.white.withValues(alpha: 0.5), size: 64),
              ),
            );
          },
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(
              color: Colors.black,
              child: const Center(
                child: CircularProgressIndicator(color: AppTheme.accentColor),
              ),
            );
          },
        ),
        
        // Gradient overlay for text readability
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(alpha: 0.3),
                Colors.black.withValues(alpha: 0.5),
                Colors.black.withValues(alpha: 0.8),
              ],
              stops: const [0.3, 0.6, 0.9],
            ),
          ),
        ),
        
        // Subtle film grain texture overlay
        Container(
          color: Colors.black.withValues(alpha: 0.05),
          child: const SizedBox.expand(),
        ),
      ],
    );
  }
  
  // Content overlay with animated text
  Widget _buildOnboardingContent(OnboardingItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Animated fade-in effect for content
          FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Subtitle with smaller text
                Text(
                  item.subtitle,
                  style: GoogleFonts.montserrat(
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                    letterSpacing: 1.5,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
                const SizedBox(height: 12),
                
                // Main title with elegant typography
                Text(
                  item.title,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 32,
                    fontWeight: FontWeight.w300,
                    letterSpacing: 0.5,
                    height: 1.2,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                
                // Description text
                Text(
                  item.description,
                  style: GoogleFonts.montserrat(
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                    height: 1.5,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 80), // Space for bottom elements
        ],
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          _onboardingItems.length,
          (index) => AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: _currentPage == index ? 24 : 8,
            height: 8,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: _currentPage == index
                  ? AppTheme.accentColor
                  : Colors.white.withValues(alpha: 0.4),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButtons() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32.0, 0, 32.0, 40.0),
      child: Column(
        children: [
          // Premium styled sign in button
          ElevatedButton(
            onPressed: _navigateToLogin,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accentColor,
              foregroundColor: AppTheme.primaryColor,
              minimumSize: const Size.fromHeight(56),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: Builder(
              builder: (context) {
                final hasLoggedIn = PreferencesService().hasLoggedInBefore;
                return Text(
                  hasLoggedIn ? 'Sign In' : 'Get Started',
                  style: GoogleFonts.montserrat(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.2,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }


}

class OnboardingItem {
  final String title;
  final String description;
  final String image;
  final String subtitle;

  OnboardingItem({
    required this.title,
    required this.description,
    required this.image,
    required this.subtitle,
  });
} 