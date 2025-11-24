import '../entities/user.dart';

abstract class AuthRepository {
  /// Get the current authenticated user
  Future<User?> getCurrentUser();
  
  /// Sign in with email and password
  Future<User> signInWithEmailAndPassword(String email, String password);
  
  /// Sign up with email and password
  Future<User> signUpWithEmailAndPassword(String email, String password, String name);
  
  /// Sign out
  Future<void> signOut();
  
  /// Check if the user is authenticated
  Future<bool> isAuthenticated();
  
  /// Update user profile
  Future<User> updateUserProfile({
    String? name,
    String? bio,
    String? profileImageUrl,
  });
} 