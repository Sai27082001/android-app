abstract final class AppEnv {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );
  static const legacySupabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
  );

  static String get supabaseClientKey {
    if (supabasePublishableKey.isNotEmpty) {
      return supabasePublishableKey;
    }

    return legacySupabaseAnonKey;
  }

  static bool get hasSupabaseConfig =>
      supabaseUrl.isNotEmpty && supabaseClientKey.isNotEmpty;
}
