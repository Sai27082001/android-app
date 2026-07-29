import 'package:book_slot_v1/app/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('shows project foundation dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: ChurchBookStallApp()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Church Book Stall'), findsOneWidget);
    expect(find.text('Project Foundation'), findsOneWidget);
    expect(find.text('Super Admin'), findsOneWidget);
    expect(find.text('Books'), findsOneWidget);
    expect(find.text('Sales'), findsOneWidget);
  });
}
