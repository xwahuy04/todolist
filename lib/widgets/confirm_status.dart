import 'package:flutter/material.dart';
import 'custom_button.dart'; 

class ConfirmStatus extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onConfirm;
  final String title;
  final String contentText;
  final String confirmText;

  const ConfirmStatus({
    super.key,
    required this.onCancel,
    required this.onConfirm,
    this.title = "Konfirmasi Ubah Status",
    this.contentText = "Apakah anda yakin ingin mengubah status task ini menjadi DONE?",
    this.confirmText = "Ya",
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
      content: Text(
        contentText,
        style: TextStyle(color: Colors.grey[700]),
      ),
      actionsPadding: const EdgeInsets.only(right: 15, bottom: 15),
      actions: [
        CustomButton(
          text: "Batal",
          onPressed: onCancel,
          color: Colors.grey[400], 
        ),
        CustomButton(
          text: confirmText,
          onPressed: onConfirm,
          color: Colors.blue[400]
        ),
      ],
    );
  }
}