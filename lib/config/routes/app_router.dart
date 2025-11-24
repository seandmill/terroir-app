import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../main.dart';
import '../themes/app_theme.dart';

// Import pages
import '../../presentation/pages/splash_page.dart';
import '../../presentation/pages/onboarding_page.dart';
import '../../presentation/pages/auth/login_page.dart';
import '../../presentation/pages/home/home_page.dart';
import '../../presentation/pages/map/map_page.dart';
import '../../presentation/pages/list/vineyard_list_page.dart';
import '../../presentation/pages/profile/profile_page.dart';
import '../../presentation/pages/search/search_page.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> _rootNavigatorKey = 
      GlobalKey<NavigatorState>(debugLabel: 'root');
  static final GlobalKey<NavigatorState> _shellNavigatorKey = 
      GlobalKey<NavigatorState>(debugLabel: 'shell');

  // Define route names as constants
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String home = '/home';
  static const String map = '/map';
  static const String list = '/list';
  static const String profile = '/profile';
  static const String search = '/search';

  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: splash,
    debugLogDiagnostics: true,
    routes: [
      // Initial routes outside the main shell
      GoRoute(
        path: splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: onboarding,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: login,
        builder: (context, state) => const LoginPage(),
      ),
      
      // Main app shell with bottom navigation
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => HomePage(),
        routes: [
          // Map tab
          GoRoute(
            path: map,
            builder: (context, state) => const MapPage(),
          ),
          
          // List tab
          GoRoute(
            path: list,
            builder: (context, state) => const VineyardListPage(),
          ),
          
          // Profile tab
          GoRoute(
            path: profile,
            builder: (context, state) => const ProfilePage(),
          ),
          
          // Search tab
          GoRoute(
            path: search,
            builder: (context, state) => const SearchPage(),
          ),
        ],
      ),
    ],
    
    // Redirect logic - check if user is authenticated
    redirect: (context, state) {
      final session = supabase.auth.currentSession;
      final isAuthenticated = session != null;
      final isAuthRoute = state.matchedLocation == login || 
                          state.matchedLocation == onboarding;

      // If the user is on the splash page, check authentication
      if (state.matchedLocation == splash) {
        return isAuthenticated ? map : onboarding;
      }

      // If user is authenticated but tries to access auth routes, redirect to map
      if (isAuthenticated && isAuthRoute) {
        return map;
      }

      // If user is not authenticated and tries to access protected routes, redirect to onboarding
      if (!isAuthenticated && !isAuthRoute && state.matchedLocation != splash) {
        return onboarding;
      }

      return null;
    },
    
    // Error handling
    errorBuilder: (context, state) => Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/images/vineyard_bg.jpg'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withValues(alpha: 0.5),
              BlendMode.darken,
            ),
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.white.withValues(alpha: 0.9),
              ),
              const SizedBox(height: 16),
              Text(
                'Oops! Something went wrong',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                state.error?.toString() ?? 'An unexpected error occurred',
                style: GoogleFonts.montserrat(
                  fontSize: 16,
                  color: Colors.white.withValues(alpha: 0.8),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go(map),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accentColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text(
                  'Return Home',
                  style: GoogleFonts.montserrat(fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
} 