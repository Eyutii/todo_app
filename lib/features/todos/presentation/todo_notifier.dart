import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/domain/todo.dart';

class TodoNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() {
    return [];
  }

  void addTask(Todo todo) {
    state = [todo, ...state];
  }

  void updateTask(
    Todo original, {
    required String title,
    required String description,
  }) {
    final index = state.indexOf(original);
    if (index == -1) return;
    final updatedTasks = [...state];
    updatedTasks[index] = Todo(
      title: title,
      description: description,
      isCompleted: original.isCompleted,
    );
    state = updatedTasks;
  }

  void deleteTask(int index) {
    final updatedTasks = [...state];
    updatedTasks.removeAt(index);
    state = updatedTasks;
  }

  void restoreTask(Todo todo, int index) {
    final updatedTasks = [...state];
    updatedTasks.insert(index.clamp(0, updatedTasks.length), todo);
    state = updatedTasks;
  }

  void toggleCompletion(int index) {
    final task = state[index];

    final updatedTask = task.copyWith(isCompleted: !task.isCompleted);

    final updatedTasks = [...state];

    updatedTasks[index] = updatedTask;
    state = updatedTasks;
  }
}

final todoProvider = NotifierProvider<TodoNotifier, List<Todo>>(
  TodoNotifier.new,
);
