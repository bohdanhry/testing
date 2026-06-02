import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:http/http.dart' as http;
import 'package:testing/services/task_service.dart';

@GenerateMocks([http.Client])
import 'task_service_test.mocks.dart';

void main() {
  group('TaskService Mock API Tests', () {
    late TaskService service;
    late MockClient mockClient;

    setUp(() {
      mockClient = MockClient();
      service = TaskService(client: mockClient);
    });

    test('fetchTasks returns items correctly on HTTP 200', () async {
      when(mockClient.get(any)).thenAnswer(
        (_) async => http.Response(
          '[{"id": 1, "title": "API Task", "completed": true}]',
          200,
        ),
      );

      final list = await service.fetchTasks();
      expect(list.length, 1);
      expect(list.first.title, 'API Task');
    });
  });
}
