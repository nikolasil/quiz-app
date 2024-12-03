import 'package:flutter/material.dart';

class AnswerWidget extends StatelessWidget {
  final String answer;
  final VoidCallback onSelect;

  const AnswerWidget({super.key, required this.answer, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onSelect,
      child: Text(answer),
    );
  }
}
