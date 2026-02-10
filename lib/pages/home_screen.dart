import 'package:flutter/material.dart';
import 'package:todo_app/widgets/confirm_box.dart';
import 'package:todo_app/widgets/confirm_status.dart';
import 'package:todo_app/widgets/dialog_box.dart';
import 'package:todo_app/widgets/list_content.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // text controller
  final _controller = TextEditingController();
  final _editController = TextEditingController();

  // list of todo task
  List toDoList = [
    ["Build Flutter App", false, TaskStatus.pending],
    ["Flutter is fun", true, TaskStatus.completed],
    ["Flutter is fun", true, TaskStatus.completed],
  ];

  // checkbox was tapped
  void checkBoxChanged(bool? value, int index) {
    setState(() {
      toDoList[index][1] = !toDoList[index][1];
    });
  }

  //save new task
  void saveNewTask() {
    setState(() {
      // ensure new task has both completed flag and TaskStatus
      toDoList.add([_controller.text, false, TaskStatus.pending]);
      _controller.clear();
    });
    Navigator.of(context).pop();
  }

  void editItem(int index) {
    setState(() {
      toDoList[index][0] = _controller.text;
      _controller.clear();
    });
    Navigator.of(context).pop();
  }

  void deleteItem(int index) {
    setState(() {
      toDoList.removeAt(index);
    });
    Navigator.of(context).pop();
  }

  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          onSaved: saveNewTask,
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  void editTask(int index) {
    _controller.text = toDoList[index][0];
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          onSaved: () => editItem(index),
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  void deleteTask(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return ConfirmBox(
          onConfirm: () => deleteItem(index),
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  void onStatus(int index) {
    final currentStatus = toDoList[index][2] as TaskStatus;

    if (currentStatus == TaskStatus.completed) {
      showDialog(
        context: context,
        builder: (context) {
          return ConfirmStatus(
            title: 'Konfirmasi Ubah Status ke Pending',
            contentText: 'Apakah anda yakin ingin mengubah status menjadi PENDING?',
            confirmText: 'Yes',
            onCancel: () => Navigator.of(context).pop(),
            onConfirm: () {
              setState(() {
                toDoList[index][2] = TaskStatus.pending;
              });
              Navigator.of(context).pop();
            },
          );
        },
      );
    } else {
      showDialog(
        context: context,
        builder: (context) {
          return ConfirmStatus(
            title: 'Konfirmasi Ubah Status ke Done',
            contentText: 'Apakah anda yakin ingin mengubah status menjadi DONE?',
            confirmText: 'Yes',
            onCancel: () => Navigator.of(context).pop(),
            onConfirm: () {
              setState(() {
                toDoList[index][2] = TaskStatus.completed;
              });
              Navigator.of(context).pop();
            },
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown[100],
      appBar: AppBar(
        title: const Text('Todo App'),
        centerTitle: false,
        backgroundColor: Colors.blueGrey,
        titleTextStyle: const TextStyle(color: Colors.white, fontSize: 24),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: createNewTask,
        label: const Text('Add Task'),
        icon: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: toDoList.length,
        itemBuilder: (context, index) {
          return ListContent(
            taskName: toDoList[index][0],
            taskStatus: toDoList[index][2],
            taskCompleted: toDoList[index][1],
            onChange: (value) => checkBoxChanged(value, index),
            onStatus: () => onStatus(index),
            onEdit: () => editTask(index),
            onDelete: () => deleteTask(index),
          );
        },
      ),
    );
  }
}
