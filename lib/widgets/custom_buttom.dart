import 'package:flutter/material.dart';

class CustomButtom extends StatelessWidget {
  final String text;
  VoidCallback onPressed;

  CustomButtom({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      color: Theme.of(context).primaryColor,
      child: Text(
        text,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}
