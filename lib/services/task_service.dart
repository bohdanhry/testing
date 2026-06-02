import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:testing/models/task.dart';

class TaskService {
  final http.Client client;

  TaskService({required this.client});

  Future<List<Task>> fetchTasks() async {
    final response = await client.get(
      Uri.parse('https://jsonplaceholder.typicode.com/todos?_limit=5'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Task.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load tasks');
    }
  }
}
