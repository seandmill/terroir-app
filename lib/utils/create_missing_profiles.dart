import 'package:flutter/material.dart';
import '../main.dart';

/// Utility function to create missing profiles for existing users
/// Call this function from a button or during app initialization
Future<void> createMissingProfiles(BuildContext context) async {
  try {
    // Get current user
    final currentUser = supabase.auth.currentUser;
    if (currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No user is currently logged in'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Check if profile exists
    final existingProfile = await supabase
        .from('terroir_profiles')
        .select()
        .eq('id', currentUser.id)
        .maybeSingle();

    if (existingProfile != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile already exists'),
          backgroundColor: Colors.green,
        ),
      );
      return;
    }

    // Create profile if it doesn't exist
    await supabase.from('terroir_profiles').insert({
      'id': currentUser.id,
      'email': currentUser.email ?? '',
      'name': currentUser.userMetadata?['name'] ?? 
              currentUser.email?.split('@')[0] ?? 'User',
      'created_at': DateTime.now().toIso8601String(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profile created successfully'),
        backgroundColor: Colors.green,
      ),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error creating profile: $e'),
        backgroundColor: Colors.red,
      ),
    );
  }
} 