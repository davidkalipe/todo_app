import 'package:flutter_riverpod/legacy.dart';
import 'package:my_todo/enum/category.dart';
import 'package:my_todo/models/todo.dart';

class TodoList extends StateNotifier<List<Todo>> {
  TodoList() : super([]);

  void addTodo(String desc, Category category) {
    final todo = Todo(id: DateTime.now().toString(), description: desc, category: category);
    state = [...state, todo];
  }

  void toggleTodo(String id) {
    state = state
        .map((t) => t.id == id ? t.copyWith(isCompleted: !t.isCompleted) : t)
        .toList();
  }

  void removeTodo(String id) {
    state = state.where((t) => t.id != id).toList();
  }
}

final todoListProvider = StateNotifierProvider<TodoList, List<Todo>>((ref) {
  return TodoList();
});
