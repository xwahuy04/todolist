import 'package:flutter/material.dart';
import '/widgets/confirm_box.dart';
import '/widgets/confirm_priority.dart';
import '/widgets/confirm_status.dart';
import '/widgets/dialog_box.dart';
import '/widgets/list_content.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

Widget _buildStatItem(String label, String value, Color color) {
  return Column(
    children: [
      Text(
        value,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
      Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
    ],
  );
}

class _ListScreenState extends State<ListScreen> {
  final _controller = TextEditingController();
  final _descController = TextEditingController(); // Controller untuk deskripsi
  final _formKey = GlobalKey<FormState>();
  DateTime _selectedDate = DateTime.now();

  List toDoList = [];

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
    return null;
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void saveNewTask() {
    if (_formKey.currentState!.validate()) {
      // Format tanggal: 12/02/2024
      String formattedDate =
          "${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}";
      String currentTime = "${DateTime.now().hour}:${DateTime.now().minute}";

      setState(() {
        toDoList.add([
          _controller.text, // [0] Nama
          false, // [1] IsDone
          TaskStatus.pending, // [2] Status
          Priority.notImportant, // [3] Priority
          _descController.text, // [4] Deskripsi
          "$formattedDate $currentTime", // [5] Waktu/Tanggal
        ]);

        // Reset setelah simpan
        _controller.clear();
        _descController.clear();
        _selectedDate = DateTime.now();
      });
      Navigator.of(context).pop();
    }
  }

  void editItem(int index) {
    if (_formKey.currentState!.validate()) {
      setState(() {
        toDoList[index][0] = _controller.text;
        toDoList[index][4] = _descController.text; // Update deskripsi
        _controller.clear();
        _descController.clear();
      });
      Navigator.of(context).pop();
    }
  }

  // --- Fungsi pembantu lainnya tetap sama ---
  void deleteItem(int index) {
    setState(() => toDoList.removeAt(index));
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
    final taskDateString = toDoList[index][5]; // Format: "12/2/2026 14:30"

    // Logika Parsing String ke DateTime
    // Kita asumsikan formatnya selalu "d/m/y H:m"
    try {
      List<String> dateTimeParts = taskDateString.split(' ');
      List<String> dateParts = dateTimeParts[0].split('/');
      List<String> timeParts = dateTimeParts[1].split(':');

      DateTime taskDeadline = DateTime(
        int.parse(dateParts[2]), // Year
        int.parse(dateParts[1]), // Month
        int.parse(dateParts[0]), // Day
        int.parse(timeParts[0]), // Hour
        int.parse(timeParts[1]), // Minute
      );

      // CEK: Jika waktu sekarang masih SEBELUM waktu task, maka blokir
      if (DateTime.now().isBefore(taskDeadline)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Belum waktunya! Task ini hanya bisa diselesaikan setelah tanggal $taskDateString',
            ),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
        return; // Berhenti di sini, jangan lanjut ke dialog status
      }
    } catch (e) {
      print("Error parsing date: $e");
    }
    final currentStatus = toDoList[index][2] as TaskStatus;
    showDialog(
      context: context,
      builder: (context) => ConfirmStatus(
        title: 'Konfirmasi Ubah Status',
        contentText: currentStatus == TaskStatus.completed
            ? 'Ubah menjadi BELUM SELESAI?'
            : 'Ubah menjadi SELESAI?',
        confirmText: 'Ya',
        onCancel: () => Navigator.of(context).pop(),
        onConfirm: () {
          setState(() {
            if (currentStatus == TaskStatus.completed) {
              toDoList[index][2] = TaskStatus.pending;
              toDoList[index][1] = false;
            } else {
              toDoList[index][2] = TaskStatus.completed;
              toDoList[index][1] = true;
            }
          });
          Navigator.of(context).pop();
        },
      ),
    );
  }

  void onPriority(int index) {
    if (toDoList[index][2] == TaskStatus.completed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Task selesai tidak bisa diubah prioritasnya'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }
    final currentPriority = toDoList[index][3] as Priority;
    showDialog(
      context: context,
      builder: (context) => ConfirmPriority(
        contentText: currentPriority == Priority.important
            ? 'Ubah prioritas menjadi BIASA?'
            : 'Ubah prioritas menjadi PENTING?',
        onCancel: () => Navigator.of(context).pop(),
        onConfirm: () {
          togglePriority(index);
          Navigator.of(context).pop();
        },
      ),
    );
  }

  void createNewTask() {
    _controller.clear();
    _descController.clear();
    _selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          return DialogBox(
            controller: _controller,
            descController: _descController,
            formKey: _formKey,
            validator: _validateTask,
            onSaved: saveNewTask,
            onCancel: () => Navigator.of(context).pop(),

            datePickerWidget: Row(
              children: [
                Text(
                  "Tanggal: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}",
                ),
                IconButton(
                  icon: const Icon(Icons.calendar_month),
                  onPressed: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: _selectedDate,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      setDialogState(() {
                        _selectedDate = picked;
                      });
                    }
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void editTask(int index) {
    if (toDoList[index][2] == TaskStatus.completed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Task selesai tidak dapat diedit'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    _controller.text = toDoList[index][0];
    _descController.text =
        toDoList[index][4]; // Load deskripsi lama ke text box

    showDialog(
      context: context,
      builder: (context) => DialogBox(
        controller: _controller,
        descController: _descController, // Pass controller
        formKey: _formKey,
        validator: _validateTask,
        onSaved: () => editItem(index),
        onCancel: () => Navigator.of(context).pop(),
        isEditMode: true,
      ),
    );
  }

  void deleteTask(int index) {
    showDialog(
      context: context,
      builder: (context) => ConfirmBox(
        onConfirm: () => deleteItem(index),
        onCancel: () => Navigator.of(context).pop(),
      ),
    );
  }

  void showDetailDialog(int index) {
    final task = toDoList[index];
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.assignment, color: Colors.blue),
            const SizedBox(width: 10),
            Expanded(child: Text(task[0])), // Nama Task
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Deskripsi:",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                task[4].toString().isEmpty ? "Tidak ada deskripsi" : task[4],
                style: const TextStyle(fontSize: 15),
              ),
              const Divider(height: 30),
              Row(
                children: [
                  const Icon(Icons.access_time, size: 16, color: Colors.grey),
                  const SizedBox(width: 5),
                  Text(
                    "Dibuat: ${task[5]}",
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Tutup", style: TextStyle(color: Colors.blue)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Hitung data statistik
    int totalTask = toDoList.length;
    int completedTask = toDoList
        .where((task) => task[2] == TaskStatus.completed)
        .length;
    int pendingTask = totalTask - completedTask;
    int importantTask = toDoList
        .where((task) => task[3] == Priority.important)
        .length;
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Todo App'),
        backgroundColor: Colors.blue[400],
        elevation: 2,
        centerTitle: true,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: createNewTask,
        label: const Text('Add Task', style: TextStyle(color: Colors.white)),
        icon: const Icon(Icons.add, color: Colors.white),
        backgroundColor: Colors.blue[300],
      ),
      body: Column(
        children: [
          // --- DASHBOARD SUMMARY ---
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.white,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem("Total", totalTask.toString(), Colors.blue),
                    _buildStatItem(
                      "Selesai",
                      completedTask.toString(),
                      Colors.green,
                    ),
                    _buildStatItem(
                      "Pending",
                      pendingTask.toString(),
                      Colors.orange,
                    ),
                    _buildStatItem(
                      "Penting",
                      importantTask.toString(),
                      Colors.red,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Progress Bar Sederhana
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: totalTask == 0 ? 0 : completedTask / totalTask,
                    backgroundColor: Colors.grey[200],
                    color: Colors.green,
                    minHeight: 8,
                  ),
                ),
              ],
            ),
          ),

          // --- LIST OF TASKS ---
          Expanded(
            child: toDoList.isEmpty
                ? const Center(child: Text('Belum ada task'))
                : ListView.builder(
                    itemCount: toDoList.length,
                    itemBuilder: (context, index) {
                      // ... isi builder tetap sama seperti kode Anda sebelumnya ...
                      final task = toDoList[index];
                      return ListContent(
                        taskName: task[0],
                        taskDescription: task.length > 4 ? task[4] : "",
                        taskTime: task.length > 5
                            ? task[5]
                            : "Waktu tidak tercatat",
                        taskStatus: task[2],
                        taskCompleted: task[1],
                        priority: task[3],
                        onStatus: () => onStatus(index),
                        onPriority: () => onPriority(index),
                        onEdit: () => editTask(index),
                        onDelete: () => deleteTask(index),
                        onDetail: () => showDetailDialog(
                          index,
                        ), // Sesuaikan dengan fungsi detail Anda
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
