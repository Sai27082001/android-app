import 'package:book_slot_v1/shared/widgets/feature_placeholder_page.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  static const routeName = 'login';
  static const routePath = '/login';

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderPage(
      title: 'Authentication',
      description:
          'Simple volunteer-friendly login will be built here with RBAC in the next project phase.',
      checklist: [
        'Role-based login for Super Admin, Inventory Manager, and Volunteer',
        'Supabase authentication integration',
        'Session handling and logout flow',
      ],
    );
  }
}
