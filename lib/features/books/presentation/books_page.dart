import 'package:book_slot_v1/shared/widgets/feature_placeholder_page.dart';
import 'package:flutter/material.dart';

class BooksPage extends StatelessWidget {
  const BooksPage({super.key});

  static const routeName = 'books';
  static const routePath = '/books';

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderPage(
      title: 'Books',
      description:
          'Book master data will live here, including title, publisher, selling price, opening stock, and active status.',
      checklist: [
        'Single add form',
        'Multi-row add workflow',
        'Excel import foundation',
      ],
    );
  }
}
