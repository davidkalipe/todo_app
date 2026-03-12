
import 'package:my_todo/enum/category.dart';

class Todo {
  final String id;
  final String description;
  final bool isCompleted;
  final Category category;

  Todo({
    required this.id,
    required this.description,
    this.isCompleted = false,
    required this.category,
  });


  Todo copyWith({String? id, String? description, bool? isCompleted, Category? category}) {
    return Todo(
      id: id ?? this.id,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      category: category ?? this.category,
    );
  }
}