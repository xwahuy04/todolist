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

  final _formKey = GlobalKey<FormState>();

  // list of todo task
  List toDoList = [
  ];

  String? _validateTask(String? value) {
    if (value == null || value.isEmpty) {
      return 'Task tidak boleh kosong';
    }
    if (value.length < 3) {
      return 'Task minimal 3 karakter';
    }
    if (value.length > 100) {
      return 'Task maksimal 100 karakter';
    }

    final isDuplicate = toDoList
        .any((task) => task[0].toString().toLowerCase() == value.toLowerCase());
    if (isDuplicate) {
      return 'Task sudah ada dalam list';
    }

    return null;
  }

  //save new task
  void saveNewTask() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        // Tambah task dengan priority default: notImportant
        toDoList.add([_controller.text, false, TaskStatus.pending, Priority.notImportant]);
        _controller.clear();
      });
      Navigator.of(context).pop();
    }
  }

  void editItem(int index) {
    if (_formKey.currentState!.validate()) {
      final originalText = toDoList[index][0];
      final newText = _controller.text;

      if (originalText != newText) {
        final isDuplicate = toDoList.any((task) =>
            task[0].toString().toLowerCase() == newText.toLowerCase());

        if (isDuplicate) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Task sudah ada dalam list'),
              duration: Duration(seconds: 2),
            ),
          );
          return;
        }
      }
      setState(() {
        toDoList[index][0] = _controller.text;
        _controller.clear();
      });
      Navigator.of(context).pop();
    }
  }

  void deleteItem(int index) {
    setState(() {
      toDoList.removeAt(index);
    });
    Navigator.of(context).pop();
  }

  void togglePriority(int index) {
    setState(() {
      final currentPriority = toDoList[index][3] as Priority;
      toDoList[index][3] = currentPriority == Priority.important
          ? Priority.notImportant
          : Priority.important;
    });
  }

  void onStatus(int index) {
    final currentStatus = toDoList[index][2] as TaskStatus;

    if (currentStatus == TaskStatus.completed) {
      showDialog(
        context: context,
        builder: (context) {
          return ConfirmStatus(
            title: 'Konfirmasi Ubah Status',
            contentText:
                'Apakah anda yakin ingin mengubah status menjadi BELUM SELESAI?',
            confirmText: 'Ya',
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
            title: 'Konfirmasi Ubah Status',
            contentText:
                'Apakah anda yakin ingin mengubah status menjadi SELESAI?',
            confirmText: 'Ya',
            onCancel: () => Navigator.of(context).pop(),
            onConfirm: () {
              setState(() {
                toDoList[index][2] = TaskStatus.completed;
                toDoList[index][1] = true;
              });
              Navigator.of(context).pop();
            },
          );
        },
      );
    }
  }

  void onPriority(int index) {
    final currentPriority = toDoList[index][3] as Priority;
    
    showDialog(
      context: context,
      builder: (context) {
        return ConfirmStatus(
          title: 'Konfirmasi Ubah Prioritas',
          contentText: currentPriority == Priority.important
              ? 'Apakah anda yakin ingin mengubah prioritas menjadi BIASA?'
              : 'Apakah anda yakin ingin mengubah prioritas menjadi PENTING?',
          confirmText: 'Ya',
          onCancel: () => Navigator.of(context).pop(),
          onConfirm: () {
            togglePriority(index);
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  void createNewTask() {
    _controller.clear();
    _formKey.currentState?.reset();

    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          formKey: _formKey,
          validator: _validateTask,
          onSaved: saveNewTask,
          onCancel: () => Navigator.of(context).pop(),
          isEditMode: false,
        );
      },
    );
  }

  void editTask(int index) {
    _controller.text = toDoList[index][0];
    _formKey.currentState?.reset();
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          formKey: _formKey,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Task tidak boleh kosong';
            }
            if (value.length < 3) {
              return 'Task minimal 3 karakter';
            }
            if (value.length > 100) {
              return 'Task maksimal 100 karakter';
            }
            final isDuplicate = toDoList.asMap().entries.any((entry) =>
                entry.key != index &&
                entry.value[0].toString().toLowerCase() == value.toLowerCase());

            if (isDuplicate) {
              return 'Task sudah ada dalam list';
            }

            return null;
          },
          onSaved: () => editItem(index),
          onCancel: () => Navigator.of(context).pop(),
          isEditMode: true,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50], 
      appBar: AppBar(
        title: const Text('Todo App'),
        centerTitle: false,
        backgroundColor: Colors.white, 
        elevation: 1, 
        titleTextStyle: const TextStyle(
          color: Colors.blueGrey, 
          fontSize: 24,
          fontWeight: FontWeight.w600, 
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: createNewTask,
        label: const Text('Add Task'),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.blue[300],
      ),
      body: toDoList.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.checklist,
                    size: 100,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Belum ada task',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Tekan tombol + untuk menambahkan task',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: toDoList.length,
              itemBuilder: (context, index) {
                return ListContent(
                  taskName: toDoList[index][0],
                  taskStatus: toDoList[index][2],
                  taskCompleted: toDoList[index][1],
                  priority: toDoList[index][3],
                  onStatus: () => onStatus(index),
                  onPriority: () => onPriority(index),
                  onEdit: () => editTask(index),
                  onDelete: () => deleteTask(index),
                );
              },
            ),
    );
  }
}