import 'package:book_slot_v1/core/config/app_env.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> bootstrapSupabase() async {
  if (!AppEnv.hasSupabaseConfig) {
    return;
  }

  await Supabase.initialize(
    url: AppEnv.supabaseUrl,
    publishableKey: AppEnv.supabaseClientKey,
  );
}
