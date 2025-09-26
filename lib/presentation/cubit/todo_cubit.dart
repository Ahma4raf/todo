import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/domain/models/todo_models.dart';
import 'package:todo/domain/repo/todo_repo.dart';

class TodoCubit extends Cubit<List<TodoModel>> {
  final TodoRepo todorepo;

  TodoCubit(this.todorepo) : super([]) {
    loadTodos();
  }

  Future<void> loadTodos() async {
    final todoList = await todorepo.getTodos();
    emit(todoList);
  }

  Future<void> addtodo(String text) async {
    final newTodo = TodoModel(id: DateTime.now().millisecond, text: text);

    await todorepo.addTodo(newTodo);

    loadTodos();
  }

  Future<void> deleteTodo(TodoModel todo) async {
    await todorepo.deleteTodo(todo);

    loadTodos();
  }

  Future<void> toggleCompletion(TodoModel todo) async {
    final updatedTodo = todo.toogleCompletion();

    await todorepo.updateTodo(updatedTodo);
    loadTodos();
  }
}
