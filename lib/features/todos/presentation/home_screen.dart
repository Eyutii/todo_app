import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/features/todos/presentation/todo_notifier.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(todoProvider);
    return Scaffold(
      appBar: AppBar(title: const Text("To-Do App")),

      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];

          return ListTile(
            onTap: () {
              context.push('/taskDetails', extra: task);
            },
            leading: Checkbox(
              value: task.isCompleted,
              onChanged: (_) {
                ref.read(todoProvider.notifier).toggleCompletion(index);
              },
            ),
            title: Text(
              task.title,
              style: TextStyle(
                decoration: task.isCompleted
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/createTask');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
