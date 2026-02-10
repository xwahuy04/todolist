import 'package:flutter/material.dart';
import 'package:todo_app/widgets/custom_buttom.dart';

class DialogBox extends StatelessWidget {
  final controller;
  VoidCallback onSaved;
  VoidCallback onCancel;
  DialogBox({
    super.key, 
    required this.controller, 
    required this.onSaved, 
    required this.onCancel
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: SizedBox(
        height: 100,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16)),
                  hintText: "Add Task"),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CustomButtom(
                  text: "Save",
                  onPressed: onSaved,
                ),
                const SizedBox(width: 4),
                CustomButtom(
                  text: "Cancel",
                  onPressed: onCancel,
                )
              ],
            ),
          ],
        ),
      ),
      backgroundColor: Colors.blueGrey[100],
    );
  }
}
