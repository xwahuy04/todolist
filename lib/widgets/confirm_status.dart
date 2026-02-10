import 'package:flutter/material.dart';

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
    this.title = 'Konfirmasi Ubah Status',
    this.contentText = 'Apakah anda yakin ingin mengubah status menjadi DONE?',
    this.confirmText = 'Yes',
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(contentText),
      actions: [
        TextButton(onPressed: onCancel, child: const Text('Cancel')),
        TextButton(onPressed: onConfirm, child: Text(confirmText))
      ],
    );
  }
}
