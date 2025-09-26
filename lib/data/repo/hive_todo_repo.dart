import 'package:hive/hive.dart';
import 'package:todo/data/models/hive_todo.dart';
import 'package:todo/domain/models/todo_models.dart';
import 'package:todo/domain/repo/todo_repo.dart';

class HiveTodoRepo implements TodoRepo {
  final Box<HiveTodo> _box = Hive.box<HiveTodo>('todos');

  @override
  Future<void> addTodo(TodoModel todo) async {
    await _box.put(todo.id, HiveTodo.fromDomain(todo));
  }

  @override
  Future<void> updateTodo(TodoModel todo) async {
    await _box.put(todo.id, HiveTodo.fromDomain(todo));
  }

  @override
  Future<void> deleteTodo(TodoModel todo) async {
    await _box.delete(todo.id);
  }

  @override
  Future<List<TodoModel>> getTodos() async {
    return _box.values.map((hiveTodo) => hiveTodo.toDomain()).toList();
  }
}
