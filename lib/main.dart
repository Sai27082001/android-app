import 'package:book_slot_v1/app/app.dart';
import 'package:book_slot_v1/core/services/supabase_bootstrap.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await bootstrapSupabase();
  runApp(const ProviderScope(child: ChurchBookStallApp()));
}
