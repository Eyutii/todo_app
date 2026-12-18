import 'package:flutter/material.dart';
import 'package:todo_app/app/responsive_body.dart';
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

      body: ResponsiveBody(
        child: tasks.isEmpty
            ? Center(
                child: Text(
                  'Add your first to-do',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.only(top: 8, bottom: 96),
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final task = tasks[index];

                  return ListTile(
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          tooltip: 'Edit task',
                          onPressed: () =>
                              context.push('/editTask', extra: task),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline),
                          tooltip: 'Delete task',
                          onPressed: () {
                            final notifier = ref.read(todoProvider.notifier);
                            notifier.deleteTask(index);

                            final messenger = ScaffoldMessenger.of(context);
                            messenger.clearSnackBars();
                            messenger.showSnackBar(
                              SnackBar(
                                content: const Text('Task deleted'),
                                duration: const Duration(seconds: 5),
                                action: SnackBarAction(
                                  label: 'Undo',
                                  onPressed: () =>
                                      notifier.restoreTask(task, index),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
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
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        decoration: task.isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                  );
                },
              ),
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
