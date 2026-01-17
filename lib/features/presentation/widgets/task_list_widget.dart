import 'package:flutter/material.dart';
import 'package:todo/core/color.dart';
import 'package:todo/features/doman/entities/todo_entity.dart';


class TaskListWidget extends StatelessWidget {
  final List<TodoEntity> todos;
  const TaskListWidget({super.key, required this.todos});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColor.white,
        ),
        child: ListView.builder(
          itemCount: todos.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(todos[index].title),
            );
          },
        ),
      ),
    );
  }
}
