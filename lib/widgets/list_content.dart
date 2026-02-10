import 'package:flutter/material.dart';

enum TaskStatus { pending, completed }

class ListContent extends StatelessWidget {
  final String taskName;
  final bool taskCompleted;
  final TaskStatus taskStatus;
  Function(bool?)? onChange;
  VoidCallback onStatus;
  VoidCallback onEdit;
  VoidCallback onDelete;

  ListContent(
      {super.key,
      required this.taskName,
      required this.taskCompleted,
      required this.taskStatus,
      required this.onStatus,
      required this.onChange,
      required this.onEdit,
      required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
            color: Colors.grey[500], 
            borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            Checkbox(
              value: taskCompleted,
              onChanged: onChange,
              activeColor: Colors.black,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    taskName,
                    style: TextStyle(
                        color: Colors.white,
                        decoration: taskCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Status: ${taskStatus == TaskStatus.completed ? "Completed" : "Pending"}",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              ),
            ),
            const Spacer(),
            Row(children: [
              IconButton(
                onPressed: onStatus,
                icon: const Icon(Icons.check),
                color: const Color.fromARGB(255, 99, 98, 97),
              ),
              IconButton(
                onPressed: onEdit,
                icon: const Icon(Icons.edit),
                color: Colors.green[300],
              ),
              IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete),
                color: Colors.red[300],
              ),
            ])
          ],
        ),
      ),
    );
  }
}
