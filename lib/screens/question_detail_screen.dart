import 'package:flutter/material.dart';
import '../models/question.dart';
import '../models/statistics.dart';

class QuestionDetailScreen extends StatelessWidget {
  final Question question;
  final String? selectedOption;

  const QuestionDetailScreen({
    super.key,
    required this.question,
    this.selectedOption,
  });

  Future<Statistics> _loadStatistics() async {
    Statistics statistics = Statistics(wrongAnswers: {}, correctAnswers: {});
    await statistics.loadStatistics();
    return statistics;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Question Detail')),
      body: FutureBuilder<Statistics>(
        future: _loadStatistics(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final statistics = snapshot.data!;
          int correctCount = statistics.correctAnswers[question.id] ?? 0;
          int wrongCount = statistics.wrongAnswers[question.id] ?? 0;

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (question.imageUrl != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        question.imageUrl!,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  const SizedBox(height: 16),
                  if (question.tags.isNotEmpty) ...[
                    const Text(
                      'Tags:',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: question.tags.map((tag) {
                        return Chip(
                          label: Text(tag),
                          backgroundColor: Colors.blue.shade100,
                          labelStyle: const TextStyle(color: Colors.blue),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                  ],
                  const Text(
                    'Question:',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    question.questionText,
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 16),
                  if (selectedOption != null)
                    Row(
                      children: [
                        const Icon(Icons.close, color: Colors.red),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            'Your Answer: $selectedOption',
                            style: const TextStyle(
                                fontSize: 18, color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.check_circle, color: Colors.green),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'Correct Answer: ${question.correctAnswer}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Statistics:',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Chip(
                        label: Text('Correct: $correctCount'),
                        backgroundColor: Colors.green.shade100,
                        labelStyle: const TextStyle(color: Colors.green),
                      ),
                      const SizedBox(width: 8),
                      Chip(
                        label: Text('Wrong: $wrongCount'),
                        backgroundColor: Colors.red.shade100,
                        labelStyle: const TextStyle(color: Colors.red),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Options:',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: question.options.length,
                    itemBuilder: (context, index) {
                      String option = question.options[index];
                      Color optionColor;

                      if (option == selectedOption) {
                        optionColor = Colors.red.withOpacity(0.1);
                      } else if (option == question.correctAnswer) {
                        optionColor = Colors.green.withOpacity(0.1);
                      } else {
                        optionColor = Colors.transparent;
                      }

                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        decoration: BoxDecoration(
                          color: optionColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          option,
                          style: const TextStyle(fontSize: 16),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
