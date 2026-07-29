import 'package:book_slot_v1/core/utils/app_constants.dart';
import 'package:book_slot_v1/features/books/presentation/books_page.dart';
import 'package:book_slot_v1/features/inventory/presentation/inventory_page.dart';
import 'package:book_slot_v1/features/reports/presentation/reports_page.dart';
import 'package:book_slot_v1/features/sales/presentation/sales_page.dart';
import 'package:book_slot_v1/shared/widgets/module_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  static const routeName = 'dashboard';
  static const routePath = '/';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.appName)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                colors: [Color(0xFF234A3E), Color(0xFF4D7766)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Project Foundation',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Simple, production-ready church book stall workflow focused on fast sales and clean inventory management.',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.white.withValues(alpha: 0.92),
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: const [
                    _DashboardChip(label: 'Flutter'),
                    _DashboardChip(label: 'Riverpod'),
                    _DashboardChip(label: 'GoRouter'),
                    _DashboardChip(label: 'Supabase'),
                    _DashboardChip(label: 'Material 3'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Target Roles',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  for (final role in AppConstants.roles)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.people_alt_outlined),
                      title: Text(role),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'MVP Modules',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          ModuleCard(
            title: 'Books',
            subtitle: 'Manage book master data and pricing.',
            icon: Icons.menu_book_outlined,
            onTap: () => context.go(BooksPage.routePath),
          ),
          ModuleCard(
            title: 'Inventory',
            subtitle: 'Add stock, update stock, and prepare imports.',
            icon: Icons.inventory_2_outlined,
            onTap: () => context.go(InventoryPage.routePath),
          ),
          ModuleCard(
            title: 'Sales',
            subtitle: 'Fast volunteer checkout flow with editable price.',
            icon: Icons.point_of_sale_outlined,
            onTap: () => context.go(SalesPage.routePath),
          ),
          ModuleCard(
            title: 'Reports',
            subtitle: 'Daily operational and stock visibility.',
            icon: Icons.bar_chart_outlined,
            onTap: () => context.go(ReportsPage.routePath),
          ),
        ],
      ),
    );
  }
}

class _DashboardChip extends StatelessWidget {
  const _DashboardChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      labelStyle: const TextStyle(color: Colors.white),
      backgroundColor: Colors.white.withValues(alpha: 0.14),
      side: BorderSide.none,
    );
  }
}
