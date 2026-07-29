import 'package:book_slot_v1/shared/widgets/feature_placeholder_page.dart';
import 'package:flutter/material.dart';

class InventoryPage extends StatelessWidget {
  const InventoryPage({super.key});

  static const routeName = 'inventory';
  static const routePath = '/inventory';

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderPage(
      title: 'Inventory',
      description:
          'Inventory managers will update stock and pricing here with clean, low-training workflows.',
      checklist: [
        'Opening stock and stock adjustments',
        'Price updates',
        'Inventory-ready import validation',
      ],
    );
  }
}
