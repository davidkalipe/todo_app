import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TodoItemCard extends StatelessWidget {
  final String description;
  final bool isCompleted;
  final VoidCallback onToggle;

  const TodoItemCard({
    super.key,
    required this.description,
    required this.isCompleted,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: CupertinoColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade100, spreadRadius: 1, blurRadius: 5,
          ),
        ]
      ),
      margin: EdgeInsets.symmetric(vertical: 5),
      padding: EdgeInsets.all(5),
      child: CupertinoButton(
        onPressed: onToggle,
        padding: EdgeInsets.zero,
        child: Row(
          children: [
            Icon(
              isCompleted
                  ? CupertinoIcons.check_mark_circled
                  : CupertinoIcons.circle,
              color: CupertinoColors.activeBlue,
              size: 26,
            ),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                description,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  decoration: isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
