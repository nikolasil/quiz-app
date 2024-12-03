import 'package:flutter/material.dart';
import '../models/question.dart';
import 'answer_widget.dart';

class QuestionWidget extends StatelessWidget {
  final Question question;
  final Function(String) onAnswerSelected;

  const QuestionWidget({super.key, required this.question, required this.onAnswerSelected});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(question.questionText),
        if (question.imageUrl != null) Image.network(question.imageUrl!),
        ...question.options.map((option) {
          return AnswerWidget(
            answer: option,
            onSelect: () => onAnswerSelected(option),
          );
        }),
      ],
    );
  }
}
