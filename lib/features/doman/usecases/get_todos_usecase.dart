import 'package:todo/features/doman/entities/todo_entity.dart';
import 'package:todo/features/doman/repositories/todo_repository.dart';

class GetTodosUseCase {
  final TodoRepository repository;
  GetTodosUseCase(this.repository);

  List<TodoEntity> call() {
    return repository.getTodos();
  }
}
