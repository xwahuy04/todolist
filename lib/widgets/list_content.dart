import 'package:flutter/material.dart';

enum TaskStatus { pending, completed }
enum Priority { important, notImportant }

class ListContent extends StatelessWidget {
  final String taskName;
  final bool taskCompleted;
  final TaskStatus taskStatus;
  final Priority priority;
  VoidCallback onStatus;
  VoidCallback onPriority;
  VoidCallback onEdit;
  VoidCallback onDelete;

  ListContent({
    super.key,
    required this.taskName,
    required this.taskCompleted,
    required this.taskStatus,
    required this.priority,
    required this.onStatus,
    required this.onPriority,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
            color: Colors.blueGrey[50], 
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ]),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      // Badge Priority
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: priority == Priority.important
                              ? Colors.red[50] // Background merah muda soft
                              : Colors.blue[50], // Background biru muda soft
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: priority == Priority.important
                                ? Colors.red[200]! // Border merah soft
                                : Colors.blue[200]!, // Border biru soft
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              priority == Priority.important
                                  ? Icons.priority_high
                                  : Icons.low_priority,
                              size: 14,
                              color: priority == Priority.important
                                  ? Colors.red[600] // Icon merah
                                  : Colors.blue[600], // Icon biru
                            ),
                            const SizedBox(width: 4),
                            Text(
                              priority == Priority.important
                                  ? "PENTING"
                                  : "TIDK PENTING",
                              style: TextStyle(
                                color: priority == Priority.important
                                    ? Colors.red[600]
                                    : Colors.blue[600],
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Badge Status
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: taskStatus == TaskStatus.completed
                              ? Colors.green[50] // Background hijau muda soft
                              : Colors.orange[50], // Background oranye muda soft
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: taskStatus == TaskStatus.completed
                                ? Colors.green[200]! // Border hijau soft
                                : Colors.orange[200]!, // Border oranye soft
                          ),
                        ),
                        child: Text(
                          taskStatus == TaskStatus.completed
                              ? "SELESAI"
                              : "BELUM SELESAI",
                          style: TextStyle(
                            color: taskStatus == TaskStatus.completed
                                ? Colors.green[600]
                                : Colors.orange[600],
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    taskName,
                    style: TextStyle(
                        color: Colors.grey[800], // Ubah warna teks
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        decoration: taskCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                // Tombol Ubah Priority
                IconButton(
                  onPressed: onPriority,
                  icon: Icon(
                    priority == Priority.important
                        ? Icons.flag
                        : Icons.outlined_flag,
                  ),
                  color: priority == Priority.important
                      ? Colors.red[400] // Warna lebih soft
                      : Colors.blue[400],
                  tooltip: priority == Priority.important
                      ? 'Ubah ke Tidak Penting'
                      : 'Tandai Penting',
                ),
                // Tombol Ubah Status
                IconButton(
                  onPressed: onStatus,
                  icon: Icon(
                    taskStatus == TaskStatus.completed
                        ? Icons.pending_actions
                        : Icons.check_circle,
                  ),
                  color: taskStatus == TaskStatus.completed
                      ? Colors.orange[400] // Warna lebih soft
                      : Colors.green[400],
                  tooltip: taskStatus == TaskStatus.completed
                      ? 'Ubah ke Belum Selesai'
                      : 'Tandai Selesai',
                ),
                IconButton(
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit),
                  color: Colors.blue[400], // Warna lebih soft
                  tooltip: 'Edit Task',
                ),
                IconButton(
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete),
                  color: Colors.red[400], // Warna lebih soft
                  tooltip: 'Hapus Task',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}