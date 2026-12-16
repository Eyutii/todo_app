import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/domain/todo.dart';
import 'package:todo_app/features/todos/presentation/todo_notifier.dart';


class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final tasks = ref.watch(todoProvider);
    return Scaffold(
      appBar: AppBar(title: const Text("To-Do App")),

      body:  ListView.builder(
        itemCount: tasks.length,
        itemBuilder:(context, index){
          final task = tasks[index];

          return ListTile(
            title: Text(task.title),
          );
        },

      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(todoProvider.notifier).addTask(
            Todo(title: "Eat BreakFast")
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
