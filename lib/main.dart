import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'config/routes/app_router.dart';
import 'config/themes/app_theme.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'services/preferences_service.dart';

Future<void> initializeApp() async {
  // Load environment variables
  await dotenv.load(fileName: '.env');
  
  // Initialize preferences service for device-specific settings
  await PreferencesService().initialize();
  
  // Initialize Supabase with our premium configuration
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
    debug: false, // Disable debug logs in production
    storageOptions: const StorageClientOptions(
      retryAttempts: 3, // Ensure reliable data persistence
    ),
  );
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await initializeApp();
  } catch (e) {
    debugPrint('Error initializing app: $e');
    return;
  }
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Terroir',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}

// Access Supabase client anywhere in the app
final supabase = Supabase.instance.client;
