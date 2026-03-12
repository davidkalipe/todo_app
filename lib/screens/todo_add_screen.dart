import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_todo/enum/category.dart';
import 'package:my_todo/providers/todo_list_provider.dart';

class TodoAddScreen extends ConsumerStatefulWidget {
  const TodoAddScreen({super.key});

  @override
  ConsumerState<TodoAddScreen> createState() => _TodoAddScreenState();
}

class _TodoAddScreenState extends ConsumerState<TodoAddScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _saving = false;
  Category _selectedCategory = Category.values.first;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _addTodo() async {
    final description = _controller.text;
    final categories = Category.values;

    if (description.isEmpty) return;
    setState(() {
      _saving = true;
    });
    await Future.delayed(Duration(microseconds: 300));
    ref.read(todoListProvider.notifier).addTodo(description, _selectedCategory);

    setState(() {
      _saving = false;
    });

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: "Add your new todo",
                  border: InputBorder.none,
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DropdownButton<Category>(
                      value: _selectedCategory,
                      items: Category.values.map((category) {
                        return DropdownMenuItem(
                          value: category,
                          child: Text(category.name.toLowerCase()),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedCategory = value!;
                        });
                      },
                    ),
                    CupertinoButton.filled(
                      color: CupertinoColors.systemBlue, 
                      onPressed: _addTodo,
                      child: Text("Save")),
                  ],
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
