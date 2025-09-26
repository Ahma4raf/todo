class TodoModel {
  final int id;
  final String text;
  final bool isCompleted;
  TodoModel({required this.id, this.isCompleted = false, required this.text});

  toogleCompletion() {
    return TodoModel(id: id, text: text, isCompleted: !isCompleted);
  }
}
