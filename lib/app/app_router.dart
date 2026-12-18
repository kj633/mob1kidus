import 'package:go_router/go_router.dart';

import '../features/todos/presentation/screens/add_todo_screen.dart';
import '../features/todos/presentation/screens/home_screen.dart';
import '../features/todos/presentation/screens/todo_detail_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/add',
      builder: (context, state) => const AddTodoScreen(),
    ),
    GoRoute(
      path: '/task/:id',
      builder: (context, state) => TodoDetailScreen(
        todoId: state.pathParameters['id']!,
      ),
    ),
  ],
);
