import 'package:book_slot_v1/app/router/app_router.dart';
import 'package:book_slot_v1/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChurchBookStallApp extends ConsumerWidget {
  const ChurchBookStallApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Church Book Stall',
      theme: AppTheme.light(),
      routerConfig: router,
    );
  }
}
