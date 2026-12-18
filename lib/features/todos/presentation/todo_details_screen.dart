import 'package:flutter/material.dart';
import 'package:todo_app/app/responsive_body.dart';
import 'package:todo_app/domain/todo.dart';

class TodoDetailsScreen extends StatelessWidget {
  const TodoDetailsScreen({super.key, required this.todo});

  final Todo todo;

  @override
  Widget build(BuildContext context) {
    final description = todo.description;

    return Scaffold(
      appBar: AppBar(title: const Text('Task Details')),
      body: ResponsiveBody(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                todo.title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 24),
              Text(
                'Description',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                description == null || description.trim().isEmpty
                    ? 'No description provided.'
                    : description,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
