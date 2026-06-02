import 'package:flutter/material.dart';
import 'package:testing/models/task.dart';
import 'package:testing/utils/validators.dart';
import 'package:testing/widgets/task_card.dart';
import 'package:testing/widgets/empty_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> tasks = [];
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  void _addTask() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        tasks.add(Task(id: DateTime.now().toString(), title: _controller.text));
      });
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo List')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _controller,
                      decoration: const InputDecoration(labelText: 'New Task'),
                      validator: Validators.validateTitle,
                    ),
                  ),
                  IconButton(
                    key: const Key('add_button'),
                    icon: const Icon(Icons.add),
                    onPressed: _addTask,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: tasks.isEmpty
                ? const EmptyState()
                : ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return TaskCard(
                        task: task,
                        onToggle: (val) {
                          setState(() {
                            tasks[index] = task.copyWith(
                              isCompleted: val ?? false,
                            );
                          });
                        },
                        onDelete: () {
                          setState(() {
                            tasks.removeAt(index);
                          });
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
