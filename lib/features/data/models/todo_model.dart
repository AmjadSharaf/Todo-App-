import 'package:todo/features/doman/entities/todo_entity.dart';

class TodoModel extends TodoEntity {
  TodoModel({
    required super.id,
    required super.title,
    required super.isCompleted,
  });
}
