import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing/screens/home_screen.dart';
import 'package:testing/widgets/task_card.dart';

void main() {
  testWidgets('HomeScreen full user integration add/remove task simulation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    // Додаємо нове завдання через форму
    await tester.enterText(find.byType(TextFormField), 'Screen Test Task');
    await tester.tap(find.byKey(const Key('add_button')));
    await tester.pump();

    // Перевіряємо відображення у списку
    expect(find.byType(TaskCard), findsOneWidget);
    expect(find.text('Screen Test Task'), findsOneWidget);

    // Видаляємо завдання
    await tester.tap(find.byKey(const Key('delete_button')));
    await tester.pump();

    expect(find.byType(TaskCard), findsNothing);
  });
}
