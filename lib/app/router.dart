import 'package:go_router/go_router.dart';
import 'package:todo_app/features/todos/presentation/create_task_screen.dart';
import 'package:todo_app/features/todos/presentation/home_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: "/", builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: "/createTask",
      builder: (context, state) => const CreateTaskScreen(),
    ),
  ],
);
