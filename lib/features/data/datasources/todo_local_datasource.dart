import 'package:todo/features/data/models/todo_model.dart';

  abstract class TodoLocalDatasource {
  List<TodoModel> getTodos();
  void addTodo(TodoModel todo);
}

class TodoLocalDataSourceImpl implements TodoLocalDatasource {
  final List<TodoModel> _todos = [];
  @override
  List<TodoModel> getTodos() => _todos;

  @override
  void addTodo(TodoModel todo) {
    _todos.add(todo);
  }
}
