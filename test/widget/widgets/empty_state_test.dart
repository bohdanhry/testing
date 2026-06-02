import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing/widgets/empty_state.dart';

void main() {
  testWidgets('EmptyState prints accurate placeholder context', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: EmptyState())),
    );

    expect(find.text('No tasks yet!'), findsOneWidget);
    expect(find.byIcon(Icons.assignment_turned_in), findsOneWidget);
  });
}
