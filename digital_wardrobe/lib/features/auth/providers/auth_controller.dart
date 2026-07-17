import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/supabase_service.dart';

// A mock switch to simulate a logged-in state without real Supabase keys
final mockSessionProvider = StateProvider<bool>((ref) => false);

final authSessionProvider = StreamProvider<Session?>((ref) {
  if (!SupabaseService.isConfigured) {
    // If Supabase isn't ready, listen to our mock switch for testing
    final isMockLoggedIn = ref.watch(mockSessionProvider);
    return isMockLoggedIn
        ? Stream.value(Session(
      accessToken: 'mock_token',
      tokenType: 'bearer',
      user: User(
        id: 'mock-user-id',
        appMetadata: {},
        userMetadata: {'full_name': 'Developer Native'},
        aud: 'authenticated',
        createdAt: DateTime.now().toIso8601String(),
      ),
    ))
        : Stream.value(null);
  }

  return SupabaseService.client.auth.onAuthStateChange.map(
        (event) => event.session,
  );
});

final authControllerProvider = AsyncNotifierProvider<AuthController, void>(
  AuthController.new,
);

class AuthController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      if (!SupabaseService.isConfigured) {
        // Simulate a short network lag, then trigger the mock login
        await Future.delayed(const Duration(seconds: 1));
        ref.read(mockSessionProvider.notifier).state = true;
        return;
      }

      await SupabaseService.client.auth.signInWithPassword(
        email: email.trim(),
        password: password,
      );
    });
  }

  Future<void> signUpWithEmail({
    required String fullName,
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      if (!SupabaseService.isConfigured) {
        await Future.delayed(const Duration(seconds: 1));
        ref.read(mockSessionProvider.notifier).state = true;
        return;
      }

      await SupabaseService.client.auth.signUp(
        email: email.trim(),
        password: password,
        data: {'full_name': fullName.trim()},
      );
    });
  }
}