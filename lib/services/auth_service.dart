import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Get current user
  User? get currentUser => _supabase.auth.currentUser;

  // Check if user is logged in
  bool get isLoggedIn => currentUser != null;

  // Auth state stream
  Stream<AuthState> get authStateChanges => _supabase.auth.onAuthStateChange;

  // Register new user
  Future<AuthResponse> register({
    required String email,
    required String password,
    required String name,
  }) async {
    final response = await _supabase.auth.signUp(
      email: email,
      password: password,
    );

    if (response.user != null) {
      // Create profile in profiles table
      await _supabase.from('profiles').insert({
        'id': response.user!.id,
        'name': name,
      });
    }

    return response;
  }

  // Login user
  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    return await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  // Logout user
  Future<void> logout() async {
    await _supabase.auth.signOut();
  }

  // Get user profile
  Future<UserModel?> getUserProfile() async {
    if (currentUser == null) return null;

    final response = await _supabase
        .from('profiles')
        .select()
        .eq('id', currentUser!.id)
        .single();

    return UserModel(
      id: currentUser!.id,
      email: currentUser!.email ?? '',
      name: response['name'] as String? ?? '',
      createdAt: DateTime.parse(response['created_at'] as String),
    );
  }

  // Update user profile
  Future<void> updateProfile({required String name}) async {
    if (currentUser == null) return;

    await _supabase
        .from('profiles')
        .update({'name': name})
        .eq('id', currentUser!.id);
  }
}
