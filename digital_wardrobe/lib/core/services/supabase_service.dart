import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );
  static const supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  static String get _publishableKey => supabasePublishableKey.isNotEmpty
      ? supabasePublishableKey
      : supabaseAnonKey;

  static bool get isConfigured =>
      supabaseUrl.isNotEmpty && _publishableKey.isNotEmpty;

  static Future<void> initializeFromEnvironment() async {
    if (!isConfigured) {
      return;
    }

    await Supabase.initialize(
      url: supabaseUrl,
      publishableKey: _publishableKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}
