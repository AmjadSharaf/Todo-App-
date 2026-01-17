import 'package:todo/features/data/datasources/todo_local_datasource.dart';
import 'package:todo/features/data/models/todo_model.dart';
import 'package:todo/features/doman/entities/todo_entity.dart';
import 'package:todo/features/doman/repositories/todo_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoLocalDatasource localDataSource;

  TodoRepositoryImpl(this.localDataSource);

  @override
  List<TodoEntity> getTodos() {
    return localDataSource.getTodos();
  }

  @override
  void addTodo(TodoEntity todo) {
    final model = TodoModel(
      id:todo.id,
      title: todo.title,
      isCompleted: todo.isCompleted,
    );

    localDataSource.addTodo(model);
  }
}