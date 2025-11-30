import 'package:supabase_flutter/supabase_flutter.dart';

class AuthServices {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Sign in with email & password
  Future<void> signInWithEmailPassword(String email, String password) async {
    try {
      final AuthResponse response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      if (response.user == null) {
        throw 'Login failed. Please check your credentials';
      }
    } on AuthException catch (e) {
      throw e.message;
    } catch (e) {
      throw 'Unexpected error: $e';
    }
  }

  // Sign up with email & password
  Future<void> signUpWithEmailPassword(String email, String password) async {
    try {
      final AuthResponse response = await _supabase.auth.signUp(
        email: email,
        password: password,
      );
      if (response.user == null) {
        throw 'Signup failed. Please check your credentials';
      }
    } on AuthException catch (e) {
      throw e.message;
    } catch (e) {
      throw 'Unexpected error: $e';
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      await _supabase.auth.signOut();
    } catch (e) {
      throw 'Sign out failed: $e';
    }
  }

  // Get user email
  String? getCurrentUserEmail() {
    // final session = _supabase.auth.currentSession;
    //final user = session?.user;
    return _supabase.auth.currentUser?.email;
  }
}
