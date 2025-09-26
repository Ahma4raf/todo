import 'package:hive/hive.dart';
import 'package:todo/domain/models/todo_models.dart';

part 'hive_todo.g.dart';

@HiveType(typeId: 0)
class HiveTodo extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  String title;

  @HiveField(2)
  bool isDone;

  HiveTodo({required this.id, required this.title, required this.isDone});
 factory HiveTodo.fromDomain(TodoModel todo) {
    return HiveTodo(
      id: todo.id,
      title: todo.text,
      isDone: todo.isCompleted,
    );
  }


  TodoModel toDomain() {
    return TodoModel(
      id: id,
      text: title,
      isCompleted: isDone,
    );
  }

}
