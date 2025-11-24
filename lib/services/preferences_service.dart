import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const String _hasLoggedInKey = 'has_logged_in_before';
  static const String _hasCompletedOnboardingKey = 'has_completed_onboarding';
  
  static final PreferencesService _instance = PreferencesService._internal();
  
  factory PreferencesService() {
    return _instance;
  }
  
  PreferencesService._internal();
  
  late SharedPreferences _prefs;
  
  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }
  
  bool get hasLoggedInBefore => _prefs.getBool(_hasLoggedInKey) ?? false;
  bool get hasCompletedOnboarding => _prefs.getBool(_hasCompletedOnboardingKey) ?? false;
  
  Future<void> setHasLoggedInBefore(bool value) async {
    await _prefs.setBool(_hasLoggedInKey, value);
  }
  
  Future<void> setHasCompletedOnboarding(bool value) async {
    await _prefs.setBool(_hasCompletedOnboardingKey, value);
  }
}
