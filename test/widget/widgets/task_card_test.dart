import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing/models/task.dart';
import 'package:testing/widgets/task_card.dart';

void main() {
  testWidgets('TaskCard handles checkbox toggle interactions', (
    WidgetTester tester,
  ) async {
    final task = Task(id: '1', title: 'Widget Card Text', isCompleted: false);
    bool? updatedCheck;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskCard(
            task: task,
            onToggle: (val) => updatedCheck = val,
            onDelete: () {},
          ),
        ),
      ),
    );

    expect(find.text('Widget Card Text'), findsOneWidget);
    await tester.tap(find.byType(Checkbox));
    expect(updatedCheck, true);
  });
}
