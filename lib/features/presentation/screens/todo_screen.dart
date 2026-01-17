import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:todo/core/color.dart';
import 'package:todo/features/presentation/cubit/todo_cubit.dart';
import 'package:todo/features/presentation/cubit/todo_state.dart';

import 'package:todo/features/presentation/widgets/app_bar_widget.dart';
import 'package:todo/features/presentation/widgets/task_list_widget.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        hoverColor: Colors.blue,
        backgroundColor: AppColor.backgroundColor,
        onPressed: () => context.push('/add-todo'),
        child: Icon(Icons.add, color: AppColor.iconColor),
      ),
      backgroundColor: AppColor.backgroundColor,

      body: BlocBuilder<TodoCubit, TodoState>(
        builder: (context, state) {
          if (state is TodoLoaded) {
            return Column(
              children: [
                AppBarWidget(),

                TaskListWidget(todos: state.todos),
                SizedBox(height: 40),
              ],
            );
          } else
            return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
