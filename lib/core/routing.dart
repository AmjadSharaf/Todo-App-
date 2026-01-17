import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../features/presentation/cubit/todo_cubit.dart';
import '../features/presentation/screens/todo_screen.dart';
import '../features/presentation/screens/add_todo_screen.dart';
import 'di/injection.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/todos',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return BlocProvider(   create: (_) => getIt<TodoCubit>(), child: child);
      },
      routes: [
        GoRoute(
          path: '/todos',
          builder: (context, state) => const TodoScreen(),
        ),
        GoRoute(
          path: '/add-todo',
          builder: (context, state) => const AddTodoScreen(),
        ),
      ],
    ),
  ],
);
