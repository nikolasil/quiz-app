import 'package:flutter/material.dart';
import '../models/statistics.dart';
import '../models/question.dart';
import '../screens/question_detail_screen.dart';
import '../services/local_storage_service.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  _StatisticsScreenState createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  Statistics statistics = Statistics(wrongAnswers: {});
  List<Question> allQuestions =
      []; // Store all the questions to map IDs to text
  bool isResetting = false; // Flag to indicate if statistics are being reset
  bool isLoading = true; // Flag to indicate if data is being loaded

  @override
  void initState() {
    super.initState();
    _loadStatistics();
    _loadQuestions(); // Load all questions to map IDs to text
  }

  // Load the statistics and questions
  Future<void> _loadStatistics() async {
    await statistics.loadStatistics();
    setState(() {});
  }

  Future<void> _loadQuestions() async {
    // Load all questions from local storage to map IDs to question text
    allQuestions = await LocalStorageService().loadQuestions();
    setState(() {
      isLoading = false; // Set loading to false when data is loaded
    });
  }

  // Reset the statistics by clearing the wrong answers map
  Future<void> _resetStatistics() async {
    setState(() {
      isResetting = true; // Show loading indicator during reset
    });

    await Future.delayed(Duration(seconds: 1)); // Simulate a delay

    setState(() {
      statistics.wrongAnswers.clear(); // Clear the wrong answers
      isResetting = false; // Hide loading indicator after reset
    });

    await statistics.saveStatistics(); // Save the cleared statistics
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Statistics')),
      body: isLoading
          ? Center(child: CircularProgressIndicator()) // Show loading indicator
          : statistics.wrongAnswers.isEmpty
              ? Center(
                  child: isResetting
                      ? CircularProgressIndicator()
                      : Text('No wrong answers recorded.'),
                )
              : Column(
                  children: [
                    // Statistics list
                    Expanded(
                      child: ListView.builder(
                        itemCount: statistics.wrongAnswers.length,
                        itemBuilder: (context, index) {
                          // Sort the wrongAnswers map by value (wrong answer count)
                          var sortedWrongAnswers = statistics
                              .wrongAnswers.entries
                              .toList()
                            ..sort((a, b) =>
                                b.value.compareTo(a.value)); // Sort descending

                          // Get the question id and wrong answer count
                          String questionId = sortedWrongAnswers[index].key;
                          int wrongAnswerCount =
                              sortedWrongAnswers[index].value;

                          // Find the question text by id
                          String questionText =
                              _getQuestionTextById(questionId);

                          return Column(
                            children: [
                              ListTile(
                                title: Text(
                                  questionText,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                subtitle:
                                    Text('Wrong answers: $wrongAnswerCount'),
                                onTap: () async {
                                  // When clicked, navigate to the QuestionDetailScreen
                                  Question question =
                                      await _getQuestionById(questionId);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          QuestionDetailScreen(
                                              question: question),
                                    ),
                                  );
                                },
                              ),
                              Divider(), // Divider added for better visual separation
                            ],
                          );
                        },
                      ),
                    ),
                    // Reset button
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: ElevatedButton(
                        onPressed: _resetStatistics,
                        child: isResetting
                            ? CircularProgressIndicator() // Show progress while resetting
                            : Text('Reset Statistics'),
                      ),
                    ),
                  ],
                ),
    );
  }

  // Helper method to get the question text by its id
  String _getQuestionTextById(String id) {
    try {
      // Find the question that matches the given id and return its text
      Question question = allQuestions.firstWhere(
        (question) => question.id == id,
        orElse: () =>
            allQuestions.first, // Return the first question if no match
      );
      return question.questionText;
    } catch (e) {
      return 'Question not found'; // Fallback if no matching question is found
    }
  }

  // Helper method to get the question by id from the list
  Future<Question> _getQuestionById(String id) async {
    try {
      // Search for the question by its id
      return allQuestions.firstWhere(
        (question) => question.id == id,
        orElse: () =>
            allQuestions.first, // Return the first question if no match
      );
    } catch (e) {
      return allQuestions.first; // Fallback if no matching question is found
    }
  }
}
