import 'package:flutter_test/flutter_test.dart';
import 'package:testing/models/task.dart';

void main() {
  group('Task Model Unit Tests', () {
    test('fromJson mapping handles properties correctly', () {
      final map = {'id': '12', 'title': 'Unit Test', 'completed': true};
      final task = Task.fromJson(map);

      expect(task.id, '12');
      expect(task.title, 'Unit Test');
      expect(task.isCompleted, true);
    });

    test('toJson encodes objects flawlessly', () {
      final task = Task(id: '99', title: 'Task Map', isCompleted: false);
      final json = task.toJson();

      expect(json['id'], '99');
      expect(json['title'], 'Task Map');
      expect(json['isCompleted'], false);
    });
  });
}
