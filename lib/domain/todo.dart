import 'package:flutter_riverpod/flutter_riverpod.dart';

class Todo {
  final String title;
  final String? description;
  final bool isCompleted;

  const Todo({required this.title, this.description, this.isCompleted = false});

  Todo copyWith({bool? isCompleted}) {
    return Todo(
      title: title,
      description: description,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  
}
