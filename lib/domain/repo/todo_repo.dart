import 'package:todo/data/models/hive_todo.dart';
import 'package:todo/domain/models/todo_models.dart';

abstract class TodoRepo {
  Future<void> addTodo(TodoModel todo);
  Future<void> updateTodo(TodoModel todo);
  Future<void> deleteTodo(TodoModel todo);
  Future<List<TodoModel>> getTodos();}
