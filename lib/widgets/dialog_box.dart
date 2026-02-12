import 'package:flutter/material.dart';
import '/widgets/custom_button.dart';

class DialogBox extends StatelessWidget {
  final TextEditingController controller;
  final TextEditingController descController; // Tambahkan ini sebagai parameter
  final GlobalKey<FormState> formKey;
  final String? Function(String?)? validator;
  final Widget? datePickerWidget;
  final bool isEditMode;
  final VoidCallback onSaved;
  final VoidCallback onCancel;

  const DialogBox({ // Gunakan const dan perbaiki parameter
    super.key,
    this.datePickerWidget,
    required this.controller,
    required this.descController, // Wajib diisi
    required this.formKey,
    this.validator,
    required this.onSaved,
    required this.onCancel,
    this.isEditMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(20),
        width: MediaQuery.of(context).size.width * 0.9,
        constraints: const BoxConstraints(maxWidth: 400),
        child: Form(
          key: formKey,
          child: SingleChildScrollView( // Tambahkan ini agar tidak overflow saat keyboard muncul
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
                
                // Input Nama Task
                TextFormField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: isEditMode ? "Edit judul task" : "Masukkan judul task",
                    filled: true,
                    fillColor: Colors.grey[100],
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  ),
                  maxLength: 100,
                  validator: validator,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                ),
                
                const SizedBox(height: 12),

                // Input Deskripsi (Text Box)
                TextFormField(
                  controller: descController, // Menggunakan controller yang dipassing
                  decoration: InputDecoration(
                    hintText: "Tambah deskripsi (opsional)...",
                    filled: true,
                    fillColor: Colors.grey[100],
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                  ),
                  maxLines: 3, 
                ),

                if (datePickerWidget != null) 
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: datePickerWidget!,
                  ),

                const SizedBox(height: 8),
                Text(
                  'Minimal 3 karakter, maksimal 100 karakter',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),

                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CustomButton(
                      text: "Batal",
                      onPressed: onCancel,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(width: 8),
                    CustomButton(
                      text: "Simpan",
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          onSaved();
                        }
                      },
                      color: Colors.blue[400],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}