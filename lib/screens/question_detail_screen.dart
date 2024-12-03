import 'package:flutter/material.dart';
import '../models/question.dart';

class QuestionDetailScreen extends StatelessWidget {
  final Question question;
  final String? selectedOption; // The wrong option selected by the user

  const QuestionDetailScreen({
    super.key,
    required this.question,
    this.selectedOption,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Question Detail')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Display the image if available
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

              SizedBox(height: 16),

              // Display the question text
              Text(
                'Question:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 8),
              Text(
                question.questionText,
                style: TextStyle(fontSize: 18),
              ),

              SizedBox(height: 16),

              // Display the user's wrong answer if provided
              if (selectedOption != null)
                Row(
                  children: [
                    Icon(Icons.close, color: Colors.red),
                    SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Your Answer: $selectedOption',
                        style: TextStyle(fontSize: 18, color: Colors.red),
                      ),
                    ),
                  ],
                ),

              SizedBox(height: 16),

              // Display the correct answer
              Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.green),
                  SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'Correct Answer: ${question.correctAnswer}',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16),

              // Display the options
              Text(
                'Options:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 8),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: question.options.length,
                itemBuilder: (context, index) {
                  String option = question.options[index];
                  Color optionColor;

                  // Highlight the selected and correct options
                  if (option == selectedOption) {
                    optionColor = Colors.red.withOpacity(0.1);
                  } else if (option == question.correctAnswer) {
                    optionColor = Colors.green.withOpacity(0.1);
                  } else {
                    optionColor = Colors.transparent;
                  }

                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: optionColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    padding: EdgeInsets.all(8),
                    child: Text(
                      option,
                      style: TextStyle(fontSize: 16),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
