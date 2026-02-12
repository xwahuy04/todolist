import 'package:flutter/material.dart';
import 'custom_button.dart';

class ConfirmBox extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  const ConfirmBox({
    super.key, 
    required this.onCancel, 
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Row(
        children: [
          Text(
            "Hapus Item",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
        ],
      ),
      content: const Text(
        'Apakah Anda yakin ingin menghapus task ini?',
        style: TextStyle(color: Colors.grey),
      ),
      actionsPadding: const EdgeInsets.only(right: 15, bottom: 15),
      actions: [
        CustomButton(
          text: "Batal",
          onPressed: onCancel,
          color: Colors.grey[400],
        ),
        CustomButton(
          text: "Hapus",
          onPressed: onConfirm,
          color: Colors.red[400],
        ),
      ],
    );
  }
}