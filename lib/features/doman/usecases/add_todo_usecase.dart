
import 'package:todo/features/doman/entities/todo_entity.dart';
import 'package:todo/features/doman/repositories/todo_repository.dart';

class AddTodoUseCase {
  final TodoRepository repository;

  AddTodoUseCase(this.repository);

  void call(TodoEntity todo) {
    repository.addTodo(todo);
  }
}