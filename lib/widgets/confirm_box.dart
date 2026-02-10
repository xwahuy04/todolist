import 'package:flutter/material.dart';

class ConfirmBox extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  const ConfirmBox({super.key, required this.onCancel, required this.onConfirm});

  @override
  Widget build(BuildContext context) {

    return AlertDialog(
      title: const Text('Hapus Item'),
      content: const Text('Apakah anda ingin menghapus item?'),
      actions: [
        TextButton(onPressed: onCancel, child: const Text('Cancel')),
        TextButton(onPressed: onConfirm, child: const Text('Yes'))
      ],
    );
  }
}