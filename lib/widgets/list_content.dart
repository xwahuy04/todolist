import 'package:flutter/material.dart';

enum TaskStatus { pending, completed }

enum Priority { important, notImportant }

class ListContent extends StatefulWidget {
  final String taskName;
  final bool taskCompleted;
  final String taskDescription;
  final TaskStatus taskStatus;
  final Priority priority;
  final String taskTime;
  final VoidCallback onStatus;
  final VoidCallback onPriority;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onDetail;

  const ListContent({
    super.key,
    required this.taskName,
    required this.taskDescription,
    required this.taskCompleted,
    required this.taskStatus,
    required this.priority,
    required this.onStatus,
    required this.onPriority,
    required this.onEdit,
    required this.onDelete,
    required this.taskTime,
    required this.onDetail,
  });

  @override
  State<ListContent> createState() => _ListContentState();
}

class _ListContentState extends State<ListContent> {
  bool _isDescExpanded = false;

  @override
  Widget build(BuildContext context) {
    final bool hasLongDesc = widget.taskDescription.length > 60;

    return Padding(
      padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.blueGrey[50],
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // === Baris atas: Badge + Tombol Detail ===
            Row(
              children: [
                // Badge Priority
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: widget.priority == Priority.important
                        ? Colors.red[50]
                        : Colors.blue[50],
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: widget.priority == Priority.important
                          ? Colors.red[200]!
                          : Colors.blue[200]!,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        widget.priority == Priority.important
                            ? Icons.priority_high
                            : Icons.low_priority,
                        size: 14,
                        color: widget.priority == Priority.important
                            ? Colors.red[600]
                            : Colors.blue[600],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        widget.priority == Priority.important
                            ? "PENTING"
                            : "TIDAK PENTING",
                        style: TextStyle(
                          color: widget.priority == Priority.important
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
                    color: widget.taskStatus == TaskStatus.completed
                        ? Colors.green[50]
                        : Colors.orange[50],
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: widget.taskStatus == TaskStatus.completed
                          ? Colors.green[200]!
                          : Colors.orange[200]!,
                    ),
                  ),
                  child: Text(
                    widget.taskStatus == TaskStatus.completed
                        ? "SELESAI"
                        : "BELUM SELESAI",
                    style: TextStyle(
                      color: widget.taskStatus == TaskStatus.completed
                          ? Colors.green[600]
                          : Colors.orange[600],
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Spacer(),
                // Tombol Detail — di luar badge, di pojok kanan atas
                Tooltip(
                  message: "Lihat Detail",
                  child: InkWell(
                    onTap: widget.onDetail,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.indigo[50],
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.indigo[200]!),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.info_outline,
                              size: 14, color: Colors.indigo[600]),
                          const SizedBox(width: 4),
                          Text(
                            "DETAIL",
                            style: TextStyle(
                              color: Colors.indigo[600],
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // === Nama Task ===
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.taskName,
                        style: TextStyle(
                          color: Colors.grey[800],
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          decoration: widget.taskCompleted
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.access_time,
                              size: 14, color: Colors.grey[500]),
                          const SizedBox(width: 4),
                          Text(
                            widget.taskTime,
                            style: TextStyle(
                                color: Colors.grey[500], fontSize: 12),
                          ),
                        ],
                      ),

                      // === Deskripsi singkat dengan toggle ===
                      if (widget.taskDescription.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          widget.taskDescription,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 13,
                            fontStyle: FontStyle.italic,
                          ),
                          maxLines: _isDescExpanded ? null : 2,
                          overflow: _isDescExpanded
                              ? TextOverflow.visible
                              : TextOverflow.ellipsis,
                        ),
                        if (hasLongDesc)
                          GestureDetector(
                            onTap: () =>
                                setState(() => _isDescExpanded = !_isDescExpanded),
                            child: Text(
                              _isDescExpanded
                                  ? "Sembunyikan"
                                  : "Lihat selengkapnya",
                              style: TextStyle(
                                color: Colors.indigo[400],
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                      ],
                    ],
                  ),
                ),


                Column(
                  children: [
                    Row(
                      children: [
                        // Toggle Priority
                        IconButton(
                          onPressed: widget.taskStatus == TaskStatus.completed
                              ? null
                              : widget.onPriority,
                          icon: Icon(
                            widget.priority == Priority.important
                                ? Icons.flag
                                : Icons.outlined_flag,
                          ),
                          color: widget.priority == Priority.important
                              ? Colors.red[400]
                              : Colors.blue[400],
                          tooltip: widget.priority == Priority.important
                              ? 'Ubah ke Tidak Penting'
                              : 'Tandai Penting',
                        ),
                        // Toggle Status
                        IconButton(
                          onPressed: widget.onStatus,
                          icon: Icon(
                            widget.taskStatus == TaskStatus.completed
                                ? Icons.pending_actions
                                : Icons.check_circle,
                          ),
                          color: widget.taskStatus == TaskStatus.completed
                              ? Colors.orange[400]
                              : Colors.green[400],
                          tooltip: widget.taskStatus == TaskStatus.completed
                              ? 'Ubah ke Belum Selesai'
                              : 'Tandai Selesai',
                        ),
                        // Edit
                       if(!widget.taskCompleted) ...[
                         IconButton(
                          onPressed: widget.taskStatus == TaskStatus.completed
                              ? null
                              : widget.onEdit,
                          icon: const Icon(Icons.edit),
                          color: Colors.blue[400],
                          tooltip: 'Edit Task',
                        ),
                       ],
                        if(widget.taskCompleted) ...[
                          IconButton(
                          onPressed: widget.onDelete,
                          icon: const Icon(Icons.delete),
                          color: Colors.red[400],
                          tooltip: 'Hapus Task',
                        ),
                        ]
                        // Hapus
                        
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}