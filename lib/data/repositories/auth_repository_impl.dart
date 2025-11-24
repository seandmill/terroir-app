import 'package:supabase_flutter/supabase_flutter.dart' as supabase_pkg;

import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';
import '../../main.dart';

class AuthRepositoryImpl implements AuthRepository {
  final supabase_pkg.SupabaseClient _supabaseClient = supabase;

  @override
  Future<User?> getCurrentUser() async {
    try {
      final authUser = _supabaseClient.auth.currentUser;
      if (authUser == null) {
        return null;
      }

      final response = await _supabaseClient
          .from('terroir_profiles')
          .select()
          .eq('id', authUser.id)
          .single();

      return UserModel.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<User> signInWithEmailAndPassword(String email, String password) async {
    try {
      final response = await _supabaseClient.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw Exception('Failed to sign in: User is null');
      }

      try {
        // Try to get the user profile
        final userResponse = await _supabaseClient
            .from('terroir_profiles')
            .select()
            .eq('id', response.user!.id)
            .single();

        return UserModel.fromJson(userResponse);
      } catch (e) {
        // If profile doesn't exist yet, create one with proper error handling
        try {
          await _supabaseClient.from('terroir_profiles').insert({
            'id': response.user!.id,
            'email': email,
            'name': email.split('@')[0], // Use part of email as name
            'created_at': DateTime.now().toIso8601String(),
          });
          
          // Try to get the newly created profile
          final userResponse = await _supabaseClient
              .from('terroir_profiles')
              .select()
              .eq('id', response.user!.id)
              .single();
              
          return UserModel.fromJson(userResponse);
        } catch (insertError) {
          // If we can't create a profile, return a basic user model
          return UserModel(
            id: response.user!.id,
            email: email,
            name: email.split('@')[0],
            createdAt: DateTime.now(),
          );
        }
      }
    } catch (e) {
      throw Exception('Failed to sign in: $e');
    }
  }

  @override
  Future<User> signUpWithEmailAndPassword(
      String email, String password, String name) async {
    try {
      final response = await _supabaseClient.auth.signUp(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw Exception('Failed to sign up');
      }

      try {
        // Create a profile for the user
        await _supabaseClient.from('terroir_profiles').insert({
          'id': response.user!.id,
          'email': email,
          'name': name,
          'created_at': DateTime.now().toIso8601String(),
        });

        // Try to get the newly created profile
        final userResponse = await _supabaseClient
            .from('terroir_profiles')
            .select()
            .eq('id', response.user!.id)
            .single();

        return UserModel.fromJson(userResponse);
      } catch (insertError) {
        // If we can't create a profile, return a basic user model
        return UserModel(
          id: response.user!.id,
          email: email,
          name: name,
          createdAt: DateTime.now(),
        );
      }
    } catch (e) {
      throw Exception('Failed to sign up: $e');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _supabaseClient.auth.signOut();
    } catch (e) {
      throw Exception('Failed to sign out: $e');
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    return _supabaseClient.auth.currentUser != null;
  }

  @override
  Future<User> updateUserProfile({
    String? name,
    String? bio,
    String? profileImageUrl,
  }) async {
    try {
      final authUser = _supabaseClient.auth.currentUser;
      if (authUser == null) {
        throw Exception('User not authenticated');
      }

      final updates = <String, dynamic>{};
      if (name != null) updates['name'] = name;
      if (bio != null) updates['bio'] = bio;
      if (profileImageUrl != null) updates['profile_image_url'] = profileImageUrl;

      await _supabaseClient
          .from('terroir_profiles')
          .update(updates)
          .eq('id', authUser.id);

      final userResponse = await _supabaseClient
          .from('terroir_profiles')
          .select()
          .eq('id', authUser.id)
          .single();

      return UserModel.fromJson(userResponse);
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }
} 