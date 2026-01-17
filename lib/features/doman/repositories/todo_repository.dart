
import 'package:todo/features/doman/entities/todo_entity.dart';

abstract class TodoRepository {
  List<TodoEntity> getTodos();
  void addTodo(TodoEntity todo);
}