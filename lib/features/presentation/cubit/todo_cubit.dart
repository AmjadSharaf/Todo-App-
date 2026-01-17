import 'package:bloc/bloc.dart';
import 'package:todo/features/doman/entities/todo_entity.dart';
import 'package:todo/features/doman/usecases/add_todo_usecase.dart';
import 'package:todo/features/doman/usecases/get_todos_usecase.dart';
import 'package:todo/features/presentation/cubit/todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  final GetTodosUseCase getTodos;
  final AddTodoUseCase addTodoUseCase;

  List<TodoEntity> _todos = [];

  TodoCubit(this.getTodos, this.addTodoUseCase) : super(TodoInitial());

  void loadTodos() {
    _todos = getTodos();
    emit(TodoLoaded(_todos));
  }

  void addTodo(String title) {
    final todo = TodoEntity(
      id: DateTime.now().toString(),
      title: title,
      isCompleted: false,
    );

    addTodoUseCase(todo);
    loadTodos();
  }
}
