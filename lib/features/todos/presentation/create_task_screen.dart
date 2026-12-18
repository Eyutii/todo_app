import 'package:flutter/material.dart';
import 'package:todo_app/app/responsive_body.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/domain/todo.dart';
import 'package:todo_app/features/todos/presentation/todo_notifier.dart';
import 'package:go_router/go_router.dart';

class CreateTaskScreen extends ConsumerStatefulWidget {
  const CreateTaskScreen({super.key, this.todo});

  final Todo? todo;

  @override
  ConsumerState<CreateTaskScreen> createState() {
    return _CreateTaskScreenState();
  }
}

class _CreateTaskScreenState extends ConsumerState<CreateTaskScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    titleController.text = widget.todo?.title ?? '';
    descriptionController.text = widget.todo?.description ?? '';
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.todo == null ? 'Create Task' : 'Edit Task'),
      ),
      body: ResponsiveBody(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 20),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Enter task here',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter the task name ';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: descriptionController,
                  minLines: 3,
                  maxLines: 6,
                  decoration: const InputDecoration(labelText: "Description"),
                ),

                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState?.validate() ?? false) {
                      final notifier = ref.read(todoProvider.notifier);
                      final original = widget.todo;
                      final title = titleController.text.trim();
                      final description = descriptionController.text.trim();
                      if (original == null) {
                        notifier.addTask(
                          Todo(title: title, description: description),
                        );
                      } else {
                        notifier.updateTask(
                          original,
                          title: title,
                          description: description,
                        );
                      }
                      context.pop();
                    }
                  },
                  child: Text(widget.todo == null ? 'Create' : 'Save Changes'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
