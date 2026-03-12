import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cupertino_bottom_sheet/flutter_cupertino_bottom_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_todo/enum/category.dart';
import 'package:my_todo/providers/todo_list_provider.dart';
import 'package:my_todo/screens/todo_add_screen.dart';
import 'package:my_todo/widgets/todo_item_card.dart';
import 'package:my_todo/widgets/todo_type_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final todos = ref.watch(todoListProvider);
    final todoSize = todos.length;

    final sortedTodos = [...todos];
    sortedTodos.sort((a, b) => a.isCompleted ? 1 : -1);

    final sortedCategories = [...Category.values];
    sortedCategories.sort((a, b) {
      final countA = todos.where((t) => t.category == a).length;
      final countB = todos.where((t) => t.category == b).length;

      return countB.compareTo(countA); // ordre décroissant
    });

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: CupertinoColors.systemBlue,
        shape: CircleBorder(),
        onPressed: () {
          Navigator.of(context).push(
            CupertinoBottomSheetRoute(
              args: CupertinoBottomSheetRouteArgs(
                appBar: CupertinoBottomSheetAppBar.withCloseButton(
                  title: "Add your new todo",
                  buttonText: 'Close',
                  onClosePressed: Navigator.of(context).pop,
                ),
                swipeSettings: SwipeSettings(canCloseBySwipe: true),
              ),
              builder: (context) {
                return TodoAddScreen();
              },
            ),
          );
        },
        child: Icon(
          CupertinoIcons.add,
          color: CupertinoColors.extraLightBackgroundGray,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    CupertinoIcons.bars,
                    size: 30,
                    color: Colors.grey.shade500,
                  ),
                  Row(
                    children: [
                      Icon(
                        CupertinoIcons.search,
                        size: 30,
                        color: Colors.grey.shade500,
                      ),
                      SizedBox(width: 15),
                      Icon(
                        CupertinoIcons.bell,
                        size: 30,
                        color: Colors.grey.shade500,
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "What's up, David!",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          color: const Color.fromARGB(255, 12, 39, 1),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "CATEGORIES",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 110,
                child: ListView.builder(
                  itemCount: sortedCategories.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    final category = sortedCategories[index];
                    final count = todos
                        .where((t) => t.category == category)
                        .length;
                    return TodoTypeCard(
                      typeName: category.name.toLowerCase(),
                      taskNumbers: count,
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(todoSize == 0 
                  ? "NO TASK YET"
                  : "TODAY'S TASKS",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: todoSize, // Replace with actual task count
                  itemBuilder: (context, index) {
                    final t = sortedTodos[index];
                    return TodoItemCard(
                      description: t.description,
                      isCompleted: t.isCompleted,
                      onToggle: () {
                        ref.read(todoListProvider.notifier).toggleTodo(t.id);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
