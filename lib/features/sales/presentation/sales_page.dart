import 'package:book_slot_v1/shared/widgets/feature_placeholder_page.dart';
import 'package:flutter/material.dart';

class SalesPage extends StatelessWidget {
  const SalesPage({super.key});

  static const routeName = 'sales';
  static const routePath = '/sales';

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderPage(
      title: 'Sales',
      description:
          'Volunteer checkout will be optimized for speed: search, select, optional price change, cart, and checkout.',
      checklist: [
        'Book search',
        'Cart and optional price override',
        'Automatic stock reduction after checkout',
      ],
    );
  }
}
