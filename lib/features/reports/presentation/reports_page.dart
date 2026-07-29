import 'package:book_slot_v1/shared/widgets/feature_placeholder_page.dart';
import 'package:flutter/material.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  static const routeName = 'reports';
  static const routePath = '/reports';

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderPage(
      title: 'Reports',
      description:
          'Operational reporting will be added here for stock visibility and sales monitoring.',
      checklist: [
        'Sales summaries',
        'Inventory reports',
        'Manager and admin visibility',
      ],
    );
  }
}
