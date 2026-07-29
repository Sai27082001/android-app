import 'package:book_slot_v1/features/auth/presentation/login_page.dart';
import 'package:book_slot_v1/features/books/presentation/books_page.dart';
import 'package:book_slot_v1/features/dashboard/presentation/dashboard_page.dart';
import 'package:book_slot_v1/features/inventory/presentation/inventory_page.dart';
import 'package:book_slot_v1/features/reports/presentation/reports_page.dart';
import 'package:book_slot_v1/features/sales/presentation/sales_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: DashboardPage.routePath,
    routes: [
      GoRoute(
        path: LoginPage.routePath,
        name: LoginPage.routeName,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: DashboardPage.routePath,
        name: DashboardPage.routeName,
        builder: (context, state) => const DashboardPage(),
      ),
      GoRoute(
        path: BooksPage.routePath,
        name: BooksPage.routeName,
        builder: (context, state) => const BooksPage(),
      ),
      GoRoute(
        path: InventoryPage.routePath,
        name: InventoryPage.routeName,
        builder: (context, state) => const InventoryPage(),
      ),
      GoRoute(
        path: SalesPage.routePath,
        name: SalesPage.routeName,
        builder: (context, state) => const SalesPage(),
      ),
      GoRoute(
        path: ReportsPage.routePath,
        name: ReportsPage.routeName,
        builder: (context, state) => const ReportsPage(),
      ),
    ],
  );
});
