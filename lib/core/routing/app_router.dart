import 'package:go_router/go_router.dart';
import 'package:todo/core/routing/route_names.dart';
import 'package:todo/features/presentation/screens/add_todo_screen.dart';
import 'package:todo/features/presentation/screens/todo_screen.dart';

class AppRouter {
  late final GoRoute route = GoRoute(
    routes: [
      GoRoute(path: RouteNames.todo, builder: (context, state) => TodoScreen()),
      ShellRoute(
        builder: (context, state, child) {
          return child;
        },
        routes: [
          GoRoute(
            path: RouteNames.addTodo,
            builder: (context, state) => AddTodoScreen(),
          ),
        ],
      ),
    ],

    path: RouteNames.splash,
    builder: (context, state) => TodoScreen(),
  );
}
