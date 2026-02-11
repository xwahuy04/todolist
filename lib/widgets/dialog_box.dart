import 'package:flutter/material.dart';
import 'package:todo_app/widgets/custom_buttom.dart';

class DialogBox extends StatelessWidget {
  final TextEditingController controller;
  final GlobalKey<FormState> formKey;
  final String? Function(String?)? validator;
  final bool isEditMode;
  final VoidCallback onSaved;
  final VoidCallback onCancel;

  DialogBox({
    super.key,
    required this.controller,
    required this.formKey,
    this.validator,
    required this.onSaved,
    required this.onCancel,
    this.isEditMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        width: MediaQuery.of(context).size.width * 0.9,
        constraints: const BoxConstraints(
          maxWidth: 400, // Batasi lebar maksimal
        ),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isEditMode ? 'Edit Task' : 'Tambah Task Baru',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey[800],
                ),
              ),
              const SizedBox(height: 16),
              
              TextFormField(
                controller: controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.blueGrey[300]!),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.blueGrey[300]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.blueGrey[700]!, width: 2),
                  ),
                  hintText: isEditMode ? "Edit task" : "Masukkan task baru",
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
                maxLength: 100,
                validator: validator,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                maxLines: 3, // Tetap 3 baris maksimal
                minLines: 1,
                textInputAction: TextInputAction.done,
              ),
              
              const SizedBox(height: 4),
              Text(
                'Minimal 3 karakter, maksimal 100 karakter',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CustomButtom(
                    text: "Cancel",
                    onPressed: onCancel,
                  ),
                  const SizedBox(width: 8),
                  CustomButtom(
                    text: "Save",
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        onSaved();
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}