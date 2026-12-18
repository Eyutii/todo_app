import 'package:go_router/go_router.dart';
import 'package:todo_app/domain/todo.dart';
import 'package:todo_app/features/todos/presentation/create_task_screen.dart';
import 'package:todo_app/features/todos/presentation/home_screen.dart';
import 'package:todo_app/features/todos/presentation/todo_details_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: "/", builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: "/createTask",
      builder: (context, state) => const CreateTaskScreen(),
    ),
    GoRoute(
      path: '/taskDetails',
      redirect: (context, state) => state.extra is Todo ? null : '/',
      builder: (context, state) => TodoDetailsScreen(todo: state.extra as Todo),
    ),
    GoRoute(
      path: '/editTask',
      redirect: (context, state) => state.extra is Todo ? null : '/',
      builder: (context, state) => CreateTaskScreen(todo: state.extra as Todo),
    ),
  ],
);
