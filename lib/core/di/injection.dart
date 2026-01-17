import 'package:get_it/get_it.dart';
import 'package:todo/features/data/datasources/todo_local_datasource.dart';
import 'package:todo/features/data/repositories/todo_repository_impl.dart';
import 'package:todo/features/doman/repositories/todo_repository.dart';
import 'package:todo/features/doman/usecases/add_todo_usecase.dart';
import 'package:todo/features/doman/usecases/get_todos_usecase.dart';
import 'package:todo/features/presentation/cubit/todo_cubit.dart';

final getIt = GetIt.instance;

void configureDependencies() {
  // DataSource
  getIt.registerLazySingleton<TodoLocalDatasource>(
    () => TodoLocalDataSourceImpl(),
  );

  // Repository
  getIt.registerLazySingleton<TodoRepository>(
    () => TodoRepositoryImpl(getIt<TodoLocalDatasource>()),
  );

  // UseCases
  getIt.registerLazySingleton(() => GetTodosUseCase(getIt()));
  getIt.registerLazySingleton(() => AddTodoUseCase(getIt()));

  // Cubit
  getIt.registerFactory(
    () => TodoCubit(getIt<GetTodosUseCase>(), getIt<AddTodoUseCase>()),
  );
}
