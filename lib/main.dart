import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo/data/models/hive_todo.dart';
import 'package:todo/data/repo/hive_todo_repo.dart';
import 'package:todo/domain/repo/todo_repo.dart';
import 'package:todo/presentation/screens/todo_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(HiveTodoAdapter());
  await Hive.openBox<HiveTodo>('todos');
  final hiveTodoRepo = HiveTodoRepo();

  runApp(MainApp(todorepo: hiveTodoRepo));
}

class MainApp extends StatelessWidget {
  final TodoRepo todorepo;
  const MainApp({super.key, required this.todorepo});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: TodoPage(todoRepo: todorepo));
  }
}
